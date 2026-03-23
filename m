From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/53] claude-code: add procps to prevent process crashes when call tree-kill
Date: Mon, 23 Mar 2026 07:09:09 +0000
Message-ID: <502444.patch.615bb47988c7@nixpkgs.nixlore.dev>
In-Reply-To: <502444@nixpkgs.nixlore.dev>
References: <502444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502444/commits/615bb47988c74002b389ab4d0fe9a08617130d08
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2bd3218adc885b203f7d6c7a67134c86ad9c1c9e)
---
 pkgs/by-name/cl/claude-code/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 6a4966cdeb59..a429ea0ef485 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -6,6 +6,7 @@
   lib,
   buildNpmPackage,
   fetchzip,
+  procps,
   writableTmpDirAsHomeHook,
   versionCheckHook,
 }:
@@ -22,6 +23,8 @@ buildNpmPackage (finalAttrs: {
 
   strictDeps = true;
 
+  strictDeps = true;
+
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
 
@@ -41,7 +44,12 @@ buildNpmPackage (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/claude \
       --set DISABLE_AUTOUPDATER 1 \
-      --unset DEV
+      --unset DEV \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          procps # claude-code uses [node-tree-kill](https://github.com/pkrumins/node-tree-kill) which requires procps's pgrep(darwin) or ps(linux)
+        ]
+      }
   '';
 
   doInstallCheck = true;
