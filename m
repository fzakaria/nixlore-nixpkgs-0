From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wl-clicker: 0.3.1 -> 0.4
Date: Wed, 19 Nov 2025 07:25:10 +0000
Message-ID: <463112.patch.5e93bc658cee@nixpkgs.nixlore.dev>
In-Reply-To: <463112@nixpkgs.nixlore.dev>
References: <463112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463112/commits/5e93bc658ceec0b04ce00905422e8e0c0e452d47
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clicker/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
index aa54cf4d6db7..cf98ccccc065 100644
--- a/pkgs/by-name/wl/wl-clicker/package.nix
+++ b/pkgs/by-name/wl/wl-clicker/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wl-clicker";
-  version = "0.3.1";
+  version = "0.4";
 
   nativeBuildInputs = [ wayland-scanner ];
   buildInputs = [
@@ -18,16 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchFromGitHub {
-    owner = "phonetic112";
+    owner = "phoneticalb";
     repo = "wl-clicker";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HuUK1kkqIdB5SdcewJ1J8elzqrFaFWC3BRV3GgcasTU=";
+    hash = "sha256-+k3iZOv12WbqpeYbYjIXBIB4mO2DrY1pl+MJn2B+cZA=";
   };
 
-  postPatch = ''
-    sed -i 's|/usr|${wlr-protocols}|g' Makefile
-  '';
-
   installPhase = ''
     runHook preInstall
 
@@ -40,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Wayland autoclicker";
     longDescription = "Script for auto clicking at incredibly high speeds - user must be a part of `input` group to run.";
-    homepage = "https://github.com/phonetic112/wl-clicker";
+    homepage = "https://github.com/phoneticalb/wl-clicker";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.Flameopathic ];
     mainProgram = "wl-clicker";
