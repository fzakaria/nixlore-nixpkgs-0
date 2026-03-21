From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] 90secondportraits: support darwin
Date: Sat, 21 Mar 2026 07:44:46 +0000
Message-ID: <501873.patch.5dec578dbc83@nixpkgs.nixlore.dev>
In-Reply-To: <501873@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873/commits/5dec578dbc8365b27aa42d824963389560a2d083
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_90secondportraits/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
index 557871e714e4..c2e1017602e7 100644
--- a/pkgs/by-name/_9/_90secondportraits/package.nix
+++ b/pkgs/by-name/_9/_90secondportraits/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     install -Dm444 90secondportraits.love $out/share/games/lovegames/90secondportraits.love
-    makeWrapper ${love}/bin/love $out/bin/90secondportraits \
+    makeWrapper ${lib.getExe love} $out/bin/90secondportraits \
       --add-flags $out/share/games/lovegames/90secondportraits.love
     runHook postInstall
   '';
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Silly speed painting game";
     mainProgram = "90secondportraits";
-    platforms = lib.platforms.linux;
+    platforms = love.meta.platforms;
     license = with lib.licenses; [
       zlib
       cc-by-sa-40
