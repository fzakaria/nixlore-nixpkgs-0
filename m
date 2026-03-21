From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] mari0: support darwin
Date: Sat, 21 Mar 2026 07:44:49 +0000
Message-ID: <501873.patch.a50d520d1083@nixpkgs.nixlore.dev>
In-Reply-To: <501873@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873/commits/a50d520d10839259887befc5e272e16b7e0e55ab
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mari0/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mari0/package.nix b/pkgs/by-name/ma/mari0/package.nix
index 4a35b3abf3dc..cfe426771ffa 100644
--- a/pkgs/by-name/ma/mari0/package.nix
+++ b/pkgs/by-name/ma/mari0/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     zip -9 -r mari0.love ./*
     strip-nondeterminism --type zip mari0.love
     install -Dm444 -t $out/share/games/lovegames/ mari0.love
-    makeWrapper ${love}/bin/love $out/bin/mari0 \
+    makeWrapper ${lib.getExe love} $out/bin/mari0 \
       --add-flags $out/share/games/lovegames/mari0.love
     runHook postInstall
   '';
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Crossover between Super Mario Bros. and Portal";
     mainProgram = "mari0";
-    platforms = lib.platforms.linux;
+    platforms = love.meta.platforms;
     license = lib.licenses.mit;
     downloadPage = "https://stabyourself.net/mari0/";
   };
