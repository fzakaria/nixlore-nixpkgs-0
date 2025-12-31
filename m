From: "Kirk Sweeney" <kirk@cntd.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix: use stdenv parsed cpu and kernel values
Date: Wed, 31 Dec 2025 02:05:56 +0000
Message-ID: <475464.patch.1f7e9bb32138@nixpkgs.nixlore.dev>
In-Reply-To: <475464@nixpkgs.nixlore.dev>
References: <475464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475464/commits/1f7e9bb321389218e77497344e4e29b1b64a9bd5
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 25 +++++++++------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index 2cef51fef12a..de443caf7148 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -10,22 +10,19 @@
 
 let
   versions = lib.importJSON ./versions.json;
-  arch =
-    if stdenv.hostPlatform.isx86_64 then
-      "x86_64"
-    else if stdenv.hostPlatform.isAarch64 then
-      "aarch64"
-    else
-      throw "Unsupported architecture";
+  arch = stdenv.hostPlatform.parsed.cpu.name;
+  # proton use macos designation instead of darwin
+  os = if stdenv.hostPlatform.isDarwin then "macos" else stdenv.hostPlatform.parsed.kernel.name;
 
-  os =
-    if stdenv.hostPlatform.isLinux then
-      "linux"
-    else if stdenv.hostPlatform.isDarwin then
-      "macos"
+  supportedCombinations = versions.passCliVersions.urls or { };
+  isSupported = supportedCombinations ? ${os} && supportedCombinations.${os} ? ${arch};
+  versionInfo =
+    if isSupported then
+      versions.passCliVersions.urls.${os}.${arch}
     else
-      throw "Unsupported OS";
-  inherit (versions.passCliVersions.urls.${os}.${arch}) url hash;
+      throw "Unsupported platform: ${os}-${arch}";
+
+  inherit (versionInfo) url hash;
   inherit (versions.passCliVersions) version;
 in
 stdenv.mkDerivation (finalAttrs: {
