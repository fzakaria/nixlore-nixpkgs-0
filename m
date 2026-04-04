From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] texlive.withPackages: replace force-output.sh with preHook
Date: Sat, 04 Apr 2026 18:35:51 +0000
Message-ID: <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
In-Reply-To: <506700@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700/commits/def81ecac4977071bca15337ce7e505781bb501e
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/build-tex-env.nix | 13 ++++++-------
 pkgs/tools/typesetting/tex/texlive/default.nix      |  1 -
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 7c5e870dfdcd..17d31e0303e7 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -10,7 +10,6 @@
   makeFontsConf,
   makeWrapper,
   runCommand,
-  writeShellScript,
   toTLPkgSets,
   perl,
 
@@ -279,12 +278,12 @@ lib.fix (
           );
           derivationArgs = {
             outputs = [ outName ];
-            nativeBuildInputs = [
-              # force the output to be ${outName} or nix-env will not work
-              (writeShellScript "force-output.sh" ''
-                export out="''${${outName}-}"
-              '')
-            ];
+
+            # force the output to be ${outName} or nix-env will not work
+            preHook = ''
+              export out="''${${outName}}"
+            '';
+
             inherit meta passthru;
           };
         }
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 6892b8331218..a5977585a827 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -241,7 +241,6 @@ let
       makeFontsConf
       makeWrapper
       runCommand
-      writeShellScript
       toTLPkgSets
       perl
       coreutils
