From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graff: init at 0.0.298
Date: Sun, 30 Aug 2026 02:24:15 +0000
Message-ID: <557885.patch.af5d811be998@nixpkgs.nixlore.dev>
In-Reply-To: <557885@nixpkgs.nixlore.dev>
References: <557885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557885/commits/af5d811be998ade1b549af78d69637c18485126d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graff/manifest.json | 21 +++++++++
 pkgs/by-name/gr/graff/package.nix   | 47 +++++++++++++++++++
 pkgs/by-name/gr/graff/update.py     | 71 +++++++++++++++++++++++++++++
 3 files changed, 139 insertions(+)
 create mode 100644 pkgs/by-name/gr/graff/manifest.json
 create mode 100644 pkgs/by-name/gr/graff/package.nix
 create mode 100755 pkgs/by-name/gr/graff/update.py

diff --git a/pkgs/by-name/gr/graff/manifest.json b/pkgs/by-name/gr/graff/manifest.json
new file mode 100644
index 000000000000..c43493ab74b5
--- /dev/null
+++ b/pkgs/by-name/gr/graff/manifest.json
@@ -0,0 +1,21 @@
+{
+  "version": "0.0.298",
+  "assets": {
+    "x86_64-linux": {
+      "url": "https://github.com/justrach/codegraff/releases/download/v0.0.298/graff-x86_64-linux.tar.gz",
+      "hash": "sha256-VqLHMFpOP7TTqux9uGZ4QKgvbT0qAu+jvEYP7hJ0QDI="
+    },
+    "aarch64-linux": {
+      "url": "https://github.com/justrach/codegraff/releases/download/v0.0.298/graff-aarch64-linux.tar.gz",
+      "hash": "sha256-W/9RoQ/9nlFHopcOU33IHEmR+daRTtRUMEfDwFnY+8c="
+    },
+    "aarch64-darwin": {
+      "url": "https://github.com/justrach/codegraff/releases/download/v0.0.298/graff-aarch64-macos.tar.gz",
+      "hash": "sha256-pgKz3vcCguzbMGbHVNdMVB3xawwzAxwkvcKwuuXtIGk="
+    },
+    "x86_64-darwin": {
+      "url": "https://github.com/justrach/codegraff/releases/download/v0.0.298/graff-x86_64-macos.tar.gz",
+      "hash": "sha256-RRX+342BEk9DJALxWd6wcrVE+C1ZRJfxlJT/SPlp26U="
+    }
+  }
+}
diff --git a/pkgs/by-name/gr/graff/package.nix b/pkgs/by-name/gr/graff/package.nix
new file mode 100644
index 000000000000..ba9c1e96fa52
--- /dev/null
+++ b/pkgs/by-name/gr/graff/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  versionCheckHook,
+}:
+
+let
+  manifest = lib.importJSON ./manifest.json;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "graff";
+  version = manifest.version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl (manifest.assets.${stdenv.hostPlatform.system});
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 graff -t $out/bin
+    install -Dm644 LICENSE -t $out/share/doc/graff
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # The macOS binary is notarized; fixups would invalidate its signature.
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  passthru.updateScript = ./update.py;
+
+  meta = {
+    description = "Fast agentic coding harness in Zig";
+    homepage = "https://codegraff.com";
+    changelog = "https://github.com/justrach/codegraff/releases/tag/v${manifest.version}";
+    license = lib.licenses.agpl3Only;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    platforms = builtins.attrNames manifest.assets;
+    mainProgram = "graff";
+  };
+})
diff --git a/pkgs/by-name/gr/graff/update.py b/pkgs/by-name/gr/graff/update.py
new file mode 100755
index 000000000000..5e27f6a9d8c2
--- /dev/null
+++ b/pkgs/by-name/gr/graff/update.py
@@ -0,0 +1,71 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i python -p "python3.withPackages (ps: with ps; [ ps.httpx ps.socksio ])"
+
+import json
+import os
+import pathlib
+import subprocess
+
+import httpx
+
+platforms = {
+    "x86_64-linux": "x86_64-linux",
+    "aarch64-linux": "aarch64-linux",
+    "aarch64-darwin": "aarch64-macos",
+    "x86_64-darwin": "x86_64-macos",
+}
+
+
+def main() -> None:
+    headers = {}
+    token = os.getenv("GITHUB_TOKEN")
+    if token is not None:
+        headers["Authorization"] = "Bearer {}".format(token)
+
+    resp = httpx.get(
+        "https://api.github.com/repos/justrach/codegraff/releases/latest",
+        headers=headers,
+    )
+
+    latest_release = resp.json().get("tag_name")
+    version = latest_release.removeprefix("v")
+
+    assets = {
+        "version": version,
+        "assets": {},
+    }
+
+    for k, v in platforms.items():
+        url = "https://github.com/justrach/codegraff/releases/download/v{}/graff-{}.tar.gz".format(
+            version, v
+        )
+
+        process = subprocess.run(
+            ["nix-prefetch-url", "--type", "sha256", url],
+            capture_output=True,
+            text=True,
+        )
+
+        process.check_returncode()
+
+        process = subprocess.run(
+            ["nix-hash", "--type", "sha256", "--to-sri", process.stdout.rstrip()],
+            capture_output=True,
+            text=True,
+        )
+
+        process.check_returncode()
+
+        hash = process.stdout.rstrip()
+        assets["assets"][k] = {
+            "url": url,
+            "hash": hash,
+        }
+
+    (pathlib.Path(__file__).parent / "manifest.json").write_text(
+        json.dumps(assets, indent=2) + "\n"
+    )
+
+
+if __name__ == "__main__":
+    main()
