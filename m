From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] techmino: fix on darwin
Date: Sat, 21 Mar 2026 07:44:54 +0000
Message-ID: <501873.patch.4e9826d86de1@nixpkgs.nixlore.dev>
In-Reply-To: <501873@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873/commits/4e9826d86de1ec3ad386eaeeb8179e71146a1242
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/techmino/ccloader.nix | 2 +-
 pkgs/by-name/te/techmino/package.nix  | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/techmino/ccloader.nix b/pkgs/by-name/te/techmino/ccloader.nix
index 010ecf59e6db..345c7a054cfc 100644
--- a/pkgs/by-name/te/techmino/ccloader.nix
+++ b/pkgs/by-name/te/techmino/ccloader.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     runHook preBuild
 
-    gcc -shared cold_clear_wrapper.c -lcold_clear -lluajit-${luajit.luaversion} -o CCLoader.so
+    $CC -shared cold_clear_wrapper.c -o CCLoader.so -lcold_clear -lluajit-${luajit.luaversion}
 
     runHook postBuild
   '';
diff --git a/pkgs/by-name/te/techmino/package.nix b/pkgs/by-name/te/techmino/package.nix
index 57688306d715..a64d29bdcca7 100644
--- a/pkgs/by-name/te/techmino/package.nix
+++ b/pkgs/by-name/te/techmino/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     cp $src $out/share/games/lovegames/techmino.love
 
     mkdir -p $out/bin
-    makeWrapper ${love}/bin/love $out/bin/techmino \
+    makeWrapper ${lib.getExe love} $out/bin/techmino \
       --add-flags $out/share/games/lovegames/techmino.love \
       --suffix LUA_CPATH : ${ccloader}/lib/lua/${luajit.luaversion}/CCLoader.so
 
@@ -76,6 +76,7 @@ stdenv.mkDerivation rec {
     downloadPage = "https://github.com/26F-Studio/Techmino/releases";
     homepage = "https://github.com/26F-Studio/Techmino/";
     license = lib.licenses.lgpl3;
+    platforms = love.meta.platforms;
     mainProgram = "techmino";
     maintainers = with lib.maintainers; [ chayleaf ];
   };
