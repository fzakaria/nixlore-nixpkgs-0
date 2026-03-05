From: "Hanabel M." <hanabel.mengistu@circleci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chunk-cli: init at 0.6.1
Date: Thu, 05 Mar 2026 16:48:28 +0000
Message-ID: <496937.patch.9b0cf7507fe2@nixpkgs.nixlore.dev>
In-Reply-To: <496937@nixpkgs.nixlore.dev>
References: <496937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496937/commits/9b0cf7507fe2f7757a7e41cbd031731227ee9d54
X-GitHub-Login: hanabel1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made-with: Cursor
---
 pkgs/by-name/ch/chunk-cli/package.nix | 70 +++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ch/chunk-cli/package.nix

diff --git a/pkgs/by-name/ch/chunk-cli/package.nix b/pkgs/by-name/ch/chunk-cli/package.nix
new file mode 100644
index 000000000000..f69f7e757a67
--- /dev/null
+++ b/pkgs/by-name/ch/chunk-cli/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chunk-cli";
+  version = "0.6.1";
+
+  src =
+    let
+      inherit (stdenv.hostPlatform) system;
+      baseUrl = "https://github.com/CircleCI-Public/chunk-cli/releases/download/v${finalAttrs.version}";
+      platform =
+        {
+          x86_64-linux = {
+            asset = "chunk-cli_Linux_x86_64.tar.gz";
+            hash = "sha256-c2shfzy/DVMty1bAlCfi2xH3BGNL9i3SaQeaOJVu9i8=";
+          };
+          aarch64-linux = {
+            asset = "chunk-cli_Linux_arm64.tar.gz";
+            hash = "sha256-wOFJpZTg9qb/Ci3YPKek6Ek8QKMV4gBVSXzl8W4qcog=";
+          };
+          x86_64-darwin = {
+            asset = "chunk-cli_Darwin_x86_64.tar.gz";
+            hash = "sha256-4rES26zi94eI0+cv9Q+fBx77zJB3NKHUASvwbzqZu0Q==";
+          };
+          aarch64-darwin = {
+            asset = "chunk-cli_Darwin_arm64.tar.gz";
+            hash = "sha256-lkjjraD3GVEllXdz1J1Pza+XYm6YQaJw3tbOFH0eofo=";
+          };
+        }
+        .${system} or (throw "Unsupported system: ${system}");
+    in
+    fetchurl {
+      url = "${baseUrl}/${platform.asset}";
+      hash = platform.hash;
+    };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    binary=$(find . -type f -executable \( -name 'chunk' -o -name 'chunk-cli' \) 2>/dev/null | head -1)
+    if [ -z "$binary" ]; then
+      binary=$(find . -type f -executable 2>/dev/null | head -1)
+    fi
+    install -m755 "$binary" $out/bin/chunk
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Chunk CLI by CircleCI - context generation from PR review comments for AI coding guidance";
+    homepage = "https://github.com/CircleCI-Public/chunk-cli";
+    changelog = "https://github.com/CircleCI-Public/chunk-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "chunk";
+    maintainers = with lib.maintainers; [ hanabelmengistu ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
