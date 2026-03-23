From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/53] claude-code: fix build for 2.1.19
Date: Mon, 23 Mar 2026 07:09:11 +0000
Message-ID: <502444.patch.86854a34e018@nixpkgs.nixlore.dev>
In-Reply-To: <502444@nixpkgs.nixlore.dev>
References: <502444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502444/commits/86854a34e018e4175e49bc5476b3dac56a1470eb
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 74081b17f426b920fb451bb39ed7f5acd8a38cf3)
---
 pkgs/by-name/cl/claude-code/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 2e97fc191b90..bf139d3104cd 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -26,8 +26,6 @@ buildNpmPackage (finalAttrs: {
 
   strictDeps = true;
 
-  strictDeps = true;
-
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
 
@@ -47,6 +45,7 @@ buildNpmPackage (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/claude \
       --set DISABLE_AUTOUPDATER 1 \
+      --set DISABLE_INSTALLATION_CHECKS 1 \
       --unset DEV \
       --prefix PATH : ${
         lib.makeBinPath (
