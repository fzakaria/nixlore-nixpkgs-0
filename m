From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muse-code: init at 1.4.10
Date: Thu, 03 Sep 2026 06:37:08 +0000
Message-ID: <559394.patch.cb87d15d5186@nixpkgs.nixlore.dev>
In-Reply-To: <559394@nixpkgs.nixlore.dev>
References: <559394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559394/commits/cb87d15d518678b7f916dc1f55b0eacda093b726
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muse-code/manifest.json | 26 ++++++++++
 pkgs/by-name/mu/muse-code/package.nix   | 53 +++++++++++++++++++++
 pkgs/by-name/mu/muse-code/update.py     | 63 +++++++++++++++++++++++++
 3 files changed, 142 insertions(+)
 create mode 100644 pkgs/by-name/mu/muse-code/manifest.json
 create mode 100644 pkgs/by-name/mu/muse-code/package.nix
 create mode 100755 pkgs/by-name/mu/muse-code/update.py

diff --git a/pkgs/by-name/mu/muse-code/manifest.json b/pkgs/by-name/mu/muse-code/manifest.json
new file mode 100644
index 000000000000..bcd48a4891ca
--- /dev/null
+++ b/pkgs/by-name/mu/muse-code/manifest.json
@@ -0,0 +1,26 @@
+{
+  "version": "1.4.10",
+  "build": "R6427.1",
+  "assets": {
+    "x86_64-linux": {
+      "name": "muse-code-1.4.10-x86_64-linux",
+      "url": "https://lookaside.facebook.com/lookaside/muse/download/?channel=muse&version=1.4.10-R6427.1&file=muse-x86-linux",
+      "hash": "sha256-3s78D7M8SO5DQZw+cqwtvHgXQ4aGEQdMcpKAf1lg388="
+    },
+    "aarch64-linux": {
+      "name": "muse-code-1.4.10-aarch64-linux",
+      "url": "https://lookaside.facebook.com/lookaside/muse/download/?channel=muse&version=1.4.10-R6427.1&file=muse-aarch64-linux",
+      "hash": "sha256-Llr6XoVgwVZRhSSa8tJ7Ppeq81HT0yJ1uOQQvnAtzjU="
+    },
+    "aarch64-darwin": {
+      "name": "muse-code-1.4.10-aarch64-darwin",
+      "url": "https://lookaside.facebook.com/lookaside/muse/download/?channel=muse&version=1.4.10-R6427.1&file=muse-aarch64-macos",
+      "hash": "sha256-Ecwa6Ie0l1u74d5zWO6SYKYSRE35zk2//6HdeFgm288="
+    },
+    "x86_64-darwin": {
+      "name": "muse-code-1.4.10-x86_64-darwin",
+      "url": "https://lookaside.facebook.com/lookaside/muse/download/?channel=muse&version=1.4.10-R6427.1&file=muse-x86-macos",
+      "hash": "sha256-KyWk8Ebu9e8c02kTTfNsq3xjp4HVGHkGpgVvC0CF3qI="
+    }
+  }
+}
diff --git a/pkgs/by-name/mu/muse-code/package.nix b/pkgs/by-name/mu/muse-code/package.nix
new file mode 100644
index 000000000000..221183d9f5b8
--- /dev/null
+++ b/pkgs/by-name/mu/muse-code/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  manifest = lib.importJSON ./manifest.json;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "muse-code";
+  version = manifest.version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl manifest.assets.${stdenv.hostPlatform.system};
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 $src $out/bin/muse
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "--version";
+
+  # The macOS binary is notarized; fixups would invalidate its signature.
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  passthru.updateScript = ./update.py;
+
+  meta = {
+    description = "Coding agent for complex coding workstreams";
+    homepage = "https://developer.meta.com/ai/products/muse-code/";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    platforms = builtins.attrNames manifest.assets;
+    mainProgram = "muse";
+  };
+})
diff --git a/pkgs/by-name/mu/muse-code/update.py b/pkgs/by-name/mu/muse-code/update.py
new file mode 100755
index 000000000000..607274413002
--- /dev/null
+++ b/pkgs/by-name/mu/muse-code/update.py
@@ -0,0 +1,63 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i python -p "python3.withPackages (ps: with ps; [ ps.httpx ps.socksio ])"
+
+import base64
+import json
+import pathlib
+import re
+
+import httpx
+
+CHANNEL_URL = "https://api.meta.ai/muse-code/channels/muse-stable"
+
+platforms = {
+    "x86_64-linux": "x86_linux",
+    "aarch64-linux": "aarch64_linux",
+    "aarch64-darwin": "aarch64_macos",
+    "x86_64-darwin": "x86_macos",
+}
+
+
+def split_version(full):
+    m = re.match(r"^(.*)-R(.*)$", full)
+    if m:
+        return m.group(1), "R" + m.group(2)
+    return full, full
+
+
+def to_sri(hex_digest):
+    return "sha256-" + base64.b64encode(bytes.fromhex(hex_digest)).decode()
+
+
+def main() -> None:
+    resp = httpx.get(CHANNEL_URL)
+    resp.raise_for_status()
+    channel = resp.json()
+
+    version, build = split_version(channel["version"])
+
+    resp = httpx.get(channel["manifest_url"])
+    resp.raise_for_status()
+    artifacts = resp.json()["artifacts"]
+
+    assets = {
+        "version": version,
+        "build": build,
+        "assets": {},
+    }
+
+    for k, v in platforms.items():
+        info = artifacts[v]
+        assets["assets"][k] = {
+            "name": f"muse-code-{version}-{k}",
+            "url": info["url"],
+            "hash": to_sri(info["checksum"]),
+        }
+
+    (pathlib.Path(__file__).parent / "manifest.json").write_text(
+        json.dumps(assets, indent=2) + "\n"
+    )
+
+
+if __name__ == "__main__":
+    main()
