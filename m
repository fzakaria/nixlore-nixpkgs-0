From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] orthorobot: support darwin
Date: Sat, 21 Mar 2026 07:44:51 +0000
Message-ID: <501873.patch.5205069742ac@nixpkgs.nixlore.dev>
In-Reply-To: <501873@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873/commits/5205069742acab3c7d2c8cd675ccf19922f772cc
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthorobot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/orthorobot/package.nix b/pkgs/by-name/or/orthorobot/package.nix
index 30342fe88487..416ea142b70c 100644
--- a/pkgs/by-name/or/orthorobot/package.nix
+++ b/pkgs/by-name/or/orthorobot/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Stabyourself";
     repo = "orthorobot";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "1ca6hvd890kxmamsmsfiqzw15ngsvb4lkihjb6kabgmss61a6s5p";
   };
 
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     install -Dm444 -t $out/share/games/lovegames/ orthorobot.love
-    makeWrapper ${love}/bin/love $out/bin/orthorobot \
+    makeWrapper ${lib.getExe love} $out/bin/orthorobot \
                 --add-flags $out/share/games/lovegames/orthorobot.love
     runHook postInstall
   '';
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Recharge the robot";
     mainProgram = "orthorobot";
-    platforms = lib.platforms.linux;
+    platforms = love.meta.platforms;
     license = lib.licenses.wtfpl;
     downloadPage = "https://stabyourself.net/orthorobot/";
   };
