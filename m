From: "Matthieu Moy" <git@matthieu-moy.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] auto-multiple-choice: prioritize . and the package's dir in $TEXINPUTS
Date: Sun, 04 Jan 2026 20:55:23 +0000
Message-ID: <476948.patch.c0e8507e79b9@nixpkgs.nixlore.dev>
In-Reply-To: <476948@nixpkgs.nixlore.dev>
References: <476948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476948/commits/c0e8507e79b9e6022f350df42cfc33c48237f14a
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A : at the start of $TEXINPUTS means LaTeX should try the standard directories
first, a : at the end means to use the standard directories as a fallback. In
case the user mixes versions of packages, there may be another
automultiplechoice.sty in the standard directories, and we don't want to use
this other one. Fix this by putting the : at the end of $TEXINPUTS.
---
 pkgs/by-name/au/auto-multiple-choice/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index 7685bfc41b83..84bb01ed7a04 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
         netpbm
       ]
     } \
-    --set TEXINPUTS ":.:$out/tex/latex"
+    --set TEXINPUTS ".:$out/tex/latex:"
   '';
 
   nativeBuildInputs = [
