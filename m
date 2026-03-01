From: "sauricat" <linshu1729@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pebl: change upon request
Date: Sun, 01 Mar 2026 02:25:47 +0000
Message-ID: <495398.patch.e01dee3b4b90@nixpkgs.nixlore.dev>
In-Reply-To: <495398@nixpkgs.nixlore.dev>
References: <495398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495398/commits/e01dee3b4b9063aa90f2ed93b58b8d7a6966603d
X-GitHub-Login: sauricat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pebl/package.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pe/pebl/package.nix b/pkgs/by-name/pe/pebl/package.nix
index 1078c8b429d8..dec6063e61c3 100644
--- a/pkgs/by-name/pe/pebl/package.nix
+++ b/pkgs/by-name/pe/pebl/package.nix
@@ -12,15 +12,17 @@
   libpng,
 }:
 
-clangStdenv.mkDerivation rec {
+clangStdenv.mkDerivation (finalAttrs: rec {
   pname = "pebl";
   version = "2.3.0";
+
   src = fetchFromGitHub {
     owner = "stmueller";
     repo = pname;
-    rev = version;
+    tag = version;
     hash = "sha256-5BJUY4HHcWSzkPEuZRY9eguLJT5OTVMMqzzcnB9XSts=";
   };
+
   buildInputs = [
     SDL2
     SDL2_ttf
@@ -31,23 +33,24 @@ clangStdenv.mkDerivation rec {
     curl
     libpng
   ];
+
   env.NIX_CFLAGS_COMPILE = ''
-    -I${SDL2.dev}/include/SDL2
+    -I${lib.getInclude SDL2}/include/SDL2
     -I${SDL2_ttf}/include/SDL2
     -I${SDL2_image}/include/SDL2
-    -I${SDL2_mixer.dev}/include/SDL2
-    -I${SDL2_net.dev}/include/SDL2
-    -I${SDL2_gfx.dev}/include/SDL2
-    -I${curl.dev}/include
+    -I${lib.getInclude SDL2_mixer}/include/SDL2
+    -I${lib.getInclude SDL2_net}/include/SDL2
+    -I${lib.getInclude SDL2_gfx}/include/SDL2
+    -I${lib.getInclude curl}/include
   '';
 
   installFlags = [ "PREFIX=${placeholder "out"}/" ];
 
   meta = {
     description = "Psychology Experiment Building Language";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     mainProgram = "pebl2";
     maintainers = with lib.maintainers; [ sauricat ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
-}
+})
