From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yara: 4.5.2 -> 4.5.4
Date: Thu, 28 Aug 2025 00:45:14 +0000
Message-ID: <437734.patch.9e7f2c9bd1d9@nixpkgs.nixlore.dev>
In-Reply-To: <437734@nixpkgs.nixlore.dev>
References: <437734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437734/commits/9e7f2c9bd1d9e85610a57fba619abcfabbd9fcfb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yara/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ya/yara/package.nix b/pkgs/by-name/ya/yara/package.nix
index 03ec0d350452..0867a3175cef 100644
--- a/pkgs/by-name/ya/yara/package.nix
+++ b/pkgs/by-name/ya/yara/package.nix
@@ -17,15 +17,15 @@
   enableStatic ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "yara";
-  version = "4.5.2";
+  version = "4.5.4";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara";
-    tag = "v${version}";
-    hash = "sha256-ryRbLXnhC7nAxtlhr4bARxmNdtPhpvGKwlOiYPYPXOE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vSwjP0wbC65jEOxY9zrHAV1gEhcZ96emqvkuUw20Twc=";
   };
 
   nativeBuildInputs = [
@@ -54,13 +54,18 @@ stdenv.mkDerivation rec {
 
   doCheck = enableStatic;
 
+  # bin/yara contain forbidden references to /build/.
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/bin/yara
+  '';
+
   meta = {
     description = "Tool to perform pattern matching for malware-related tasks";
     homepage = "http://Virustotal.github.io/yara/";
-    changelog = "https://github.com/VirusTotal/yara/releases/tag/v${version}";
+    changelog = "https://github.com/VirusTotal/yara/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "yara";
     platforms = lib.platforms.all;
   };
-}
+})
