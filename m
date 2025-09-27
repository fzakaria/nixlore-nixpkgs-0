From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acli: init at 1.3.7
Date: Sat, 27 Sep 2025 17:26:08 +0000
Message-ID: <446714.patch.ebf0c14e73ac@nixpkgs.nixlore.dev>
In-Reply-To: <446714@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714/commits/ebf0c14e73ac9fef5a0c0e221ed96a0ccb15c3ac
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acli/package.nix   | 63 +++++++++++++++++++++
 pkgs/by-name/ac/acli/sources.json  | 21 +++++++
 pkgs/by-name/ac/acli/unwrapped.nix | 57 +++++++++++++++++++
 pkgs/by-name/ac/acli/update.py     | 90 ++++++++++++++++++++++++++++++
 4 files changed, 231 insertions(+)
 create mode 100644 pkgs/by-name/ac/acli/package.nix
 create mode 100644 pkgs/by-name/ac/acli/sources.json
 create mode 100644 pkgs/by-name/ac/acli/unwrapped.nix
 create mode 100755 pkgs/by-name/ac/acli/update.py

diff --git a/pkgs/by-name/ac/acli/package.nix b/pkgs/by-name/ac/acli/package.nix
new file mode 100644
index 000000000000..8a30efaa4073
--- /dev/null
+++ b/pkgs/by-name/ac/acli/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenvNoCC,
+  buildFHSEnv,
+  callPackage,
+  fetchurl,
+}:
+let
+  sources = builtins.fromJSON (builtins.readFile ./sources.json);
+
+  src =
+    fetchurl
+      sources.sources.${stdenvNoCC.hostPlatform.system}
+        or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+  version = sources.version;
+
+  meta = {
+    description = "Atlassian Command Line Interface";
+    homepage = "https://developer.atlassian.com/cloud/acli/guides/introduction";
+    maintainers = with lib.maintainers; [ moraxyc ];
+    platforms = lib.attrNames sources.sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "acli";
+  };
+
+  updateScript = ./update.py;
+
+  unwrapped = callPackage ./unwrapped.nix {
+    inherit
+      src
+      version
+      meta
+      updateScript
+      ;
+  };
+  wrapped = buildFHSEnv {
+    pname = "acli";
+    inherit version;
+
+    targetPkgs =
+      p: with p; [
+        unwrapped
+
+        cacert
+        openssl
+
+        # For rovodev
+        zlib
+        libffi
+        sqlite
+      ];
+
+    runScript = "acli";
+
+    passthru = {
+      inherit unwrapped updateScript;
+    };
+
+    inherit meta;
+  };
+in
+if stdenvNoCC.hostPlatform.isLinux then wrapped else unwrapped.override { pname = "acli"; }
diff --git a/pkgs/by-name/ac/acli/sources.json b/pkgs/by-name/ac/acli/sources.json
new file mode 100644
index 000000000000..64fff6d139b1
--- /dev/null
+++ b/pkgs/by-name/ac/acli/sources.json
@@ -0,0 +1,21 @@
+{
+  "version": "1.3.7-stable",
+  "sources": {
+    "aarch64-darwin": {
+      "url": "https://acli.atlassian.com/darwin/1.3.7-stable/acli_1.3.7-stable_darwin_arm64.tar.gz",
+      "sha256": "0996a8833625bb74f6af55ec628a1208546631f2e10157ee171e98f38d30dce3"
+    },
+    "aarch64-linux": {
+      "url": "https://acli.atlassian.com/linux/1.3.7-stable/acli_1.3.7-stable_linux_arm64.tar.gz",
+      "sha256": "698e66275bbb1fadbb1bc25c3ac0c014d846ec7fcb8c87c332cdfda3cf539d5f"
+    },
+    "x86_64-darwin": {
+      "url": "https://acli.atlassian.com/darwin/1.3.7-stable/acli_1.3.7-stable_darwin_amd64.tar.gz",
+      "sha256": "02597287d54a39f514dae9ca8d60d3f4ad1eee28fcb2ffc7282fe182398a1438"
+    },
+    "x86_64-linux": {
+      "url": "https://acli.atlassian.com/linux/1.3.7-stable/acli_1.3.7-stable_linux_amd64.tar.gz",
+      "sha256": "43c54b31f5def20cf0f29af9f8987c8b6180d6a875b26e129e11179b8b0d2654"
+    }
+  }
+}
diff --git a/pkgs/by-name/ac/acli/unwrapped.nix b/pkgs/by-name/ac/acli/unwrapped.nix
new file mode 100644
index 000000000000..8118da0d6f30
--- /dev/null
+++ b/pkgs/by-name/ac/acli/unwrapped.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  versionCheckHook,
+  installShellFiles,
+
+  writeShellApplication,
+  curl,
+  gnugrep,
+  common-updater-scripts,
+
+  pname ? "acli-unwrapped",
+  src,
+  version,
+  meta,
+  updateScript,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    src
+    version
+    meta
+    ;
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 acli $out/bin/acli
+  ''
+  + lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd acli \
+      --bash <($out/bin/acli completion bash) \
+      --fish <($out/bin/acli completion fish) \
+      --zsh <($out/bin/acli completion zsh)
+
+    mkdir -p $out/share/powershell
+    $out/bin/acli completion powershell > $out/share/powershell/acli.Completion.ps1
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit updateScript;
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
+
+})
diff --git a/pkgs/by-name/ac/acli/update.py b/pkgs/by-name/ac/acli/update.py
new file mode 100755
index 000000000000..4afb0b902f6d
--- /dev/null
+++ b/pkgs/by-name/ac/acli/update.py
@@ -0,0 +1,90 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p
+
+import re
+import json
+import os
+import sys
+from urllib.request import urlopen, Request
+
+
+def get_arch_os_key(url) -> str:
+    if "darwin_amd64" in url:
+        return "x86_64-darwin"
+    elif "darwin_arm64" in url:
+        return "aarch64-darwin"
+    elif "linux_amd64" in url:
+        return "x86_64-linux"
+    elif "linux_arm64" in url:
+        return "aarch64-linux"
+    else:
+        raise Exception(f"Unknown architecture: {url}")
+
+
+def fetch_content(url: str) -> str:
+    req = Request(url)
+    if "GITHUB_TOKEN" in os.environ:
+        req.add_header("Authorization", f"Bearer {os.environ['GITHUB_TOKEN']}")
+
+    with urlopen(req) as resp:
+        return resp.read().decode("utf-8")
+
+
+def parse_and_check(content):
+    data = {"version": "", "sources": {}}
+
+    version_match = re.search(r'version\s+"([^"]+)"', content)
+    if not version_match:
+        raise ValueError("Could not find version!")
+
+    version = version_match.group(1)
+    data["version"] = version
+    print(f"Detected version: {version}")
+
+    old_version = os.environ.get("UPDATE_NIX_OLD_VERSION")
+    if old_version == version:
+        print("No newer version available!")
+        sys.exit(0)
+
+    pattern = re.compile(
+        r'url\s+"([^"]+)"(?:,\s*using:\s*\S+)?\s+sha256\s+"([a-fA-F0-9]+)"'
+    )
+    matches = pattern.findall(content)
+
+    if not matches:
+        raise ValueError(
+            "Regex failed to find any URL/SHA256 pairs. The Formula format might have changed."
+        )
+
+    for url, hex_sha in matches:
+        key = get_arch_os_key(url)
+
+        data["sources"][key] = {"url": url, "sha256": hex_sha}
+
+    data["sources"] = dict(sorted(data["sources"].items()))
+
+    return data
+
+
+def main():
+    try:
+        ruby_content = fetch_content(
+            "https://github.com/atlassian/homebrew-acli/raw/refs/heads/main/Formula/acli.rb"
+        )
+        result = parse_and_check(ruby_content)
+
+        output_path = os.path.join(
+            os.path.dirname(os.path.realpath(__file__)), "sources.json"
+        )
+
+        with open(output_path, "w") as f:
+            json.dump(result, f, indent=2)
+            f.write("\n")
+
+    except Exception as e:
+        print(f"Error: {e}", file=sys.stderr)
+        sys.exit(1)
+
+
+if __name__ == "__main__":
+    main()
