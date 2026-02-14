From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wineasio: use finalAttrs
Date: Sat, 14 Feb 2026 19:26:10 +0000
Message-ID: <490483.patch.5f18e7366b86@nixpkgs.nixlore.dev>
In-Reply-To: <490483@nixpkgs.nixlore.dev>
References: <490483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490483/commits/5f18e7366b863f5f9ca0f1e49fb56277d07c2648
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wineasio/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wi/wineasio/package.nix b/pkgs/by-name/wi/wineasio/package.nix
index 6d390c0fcce0..717f6bff4e84 100644
--- a/pkgs/by-name/wi/wineasio/package.nix
+++ b/pkgs/by-name/wi/wineasio/package.nix
@@ -10,24 +10,24 @@
   qt6,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wineasio";
   version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "wineasio";
     repo = "wineasio";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Yw07XBzllbZ7l1XZcCvEaxZieaHLVxM5cmBM+HAjtQ4=";
     fetchSubmodules = true;
   };
 
   wineasio-settings = python3Packages.buildPythonApplication {
-    inherit src version;
+    inherit (finalAttrs) src version;
     pname = "wineasio-settings";
     pyproject = false;
 
-    sourceRoot = "${src.name}/gui";
+    sourceRoot = "${finalAttrs.src.name}/gui";
 
     postPatch = ''
       patchShebangs wineasio-settings
@@ -76,14 +76,14 @@ stdenv.mkDerivation rec {
     install -D build64/wineasio64.dll.so $out/lib/wine/x86_64-unix/wineasio64.dll.so
 
     mkdir -p $out/bin
-    ln -s ${wineasio-settings}/bin/wineasio-settings $out/bin/wineasio-settings
+    ln -s ${finalAttrs.wineasio-settings}/bin/wineasio-settings $out/bin/wineasio-settings
 
     runHook postInstall
   '';
 
   meta = {
     homepage = "https://github.com/wineasio/wineasio";
-    changelog = "https://github.com/wineasio/wineasio/releases/tag/${src.tag}";
+    changelog = "https://github.com/wineasio/wineasio/releases/tag/${finalAttrs.src.tag}";
     description = "ASIO to JACK driver for WINE";
     license = with lib.licenses; [
       gpl2
@@ -92,4 +92,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ lovesegfault ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
