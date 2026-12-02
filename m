From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sdl-jstest: 0.2.2-unstable-2026-07-03 -> 0.2.2-unstable-2026-11-20
Date: Wed, 02 Dec 2026 07:37:14 +0000
Message-ID: <596462.patch.e6016a4f4419@nixpkgs.nixlore.dev>
In-Reply-To: <596462@nixpkgs.nixlore.dev>
References: <596462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596462/commits/e6016a4f4419368c3129982cc88871d800691199
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sd/sdl-jstest/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sd/sdl-jstest/package.nix b/pkgs/by-name/sd/sdl-jstest/package.nix
index 7dfab17527c5..3d6ba43435fa 100644
--- a/pkgs/by-name/sd/sdl-jstest/package.nix
+++ b/pkgs/by-name/sd/sdl-jstest/package.nix
@@ -6,37 +6,36 @@
   pkg-config,
   SDL2,
   ncurses,
-  docbook_xsl,
-  git,
+  sdl3,
   nix-update-script,
 }:
 
 stdenv.mkDerivation {
   pname = "sdl-jstest";
-  version = "0.2.2-unstable-2026-07-03";
+  version = "0.2.2-unstable-2026-11-20";
 
   src = fetchFromGitHub {
     owner = "Grumbel";
     repo = "sdl-jstest";
-    rev = "b8eae565aefa8f1723eb0a64be94de309525d204";
-    hash = "sha256-kS1FcoRUInVkksI2SKQ5oCnEYSZzpf3X+db1KmRzJwI=";
-    fetchSubmodules = true;
+    rev = "3f4933865fb0e01c789bc78d3b42eb8626790294";
+    hash = "sha256-w1tVEVna0NA+z77fUlrF7sB8HUrOncYbnynURP7OYUo=";
   };
 
   buildInputs = [
     SDL2
     ncurses
+    sdl3
   ];
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    docbook_xsl
-    git
   ];
 
   cmakeFlags = [ (lib.cmakeBool "BUILD_SDL_JSTEST" false) ];
 
+  doCheck = true;
+
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
   };
