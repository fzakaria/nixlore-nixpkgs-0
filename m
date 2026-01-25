From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.devShellTools.nixos: deprecate phases
Date: Sun, 25 Jan 2026 16:39:18 +0000
Message-ID: <483682.patch.37275c8058a4@nixpkgs.nixlore.dev>
In-Reply-To: <483682@nixpkgs.nixlore.dev>
References: <483682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483682/commits/37275c8058a48b82d7cc445d3a1e370329f28c09
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/mkshell/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
index 83dfeca87fce..26990e777ca5 100644
--- a/pkgs/build-support/mkshell/default.nix
+++ b/pkgs/build-support/mkshell/default.nix
@@ -54,9 +54,7 @@ stdenv.mkDerivation (
       lib.catAttrs "shellHook" (lib.reverseList inputsFrom ++ [ attrs ])
     );
 
-    phases = [ "buildPhase" ];
-
-    buildPhase = ''
+    buildCommand = ''
       { echo "------------------------------------------------------------";
         echo " WARNING: the existence of this path is not guaranteed.";
         echo " It is an internal implementation detail for pkgs.mkShell.";
