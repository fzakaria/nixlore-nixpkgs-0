From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.devShellTools.nixos: deprecate phases
Date: Tue, 19 Aug 2025 19:41:46 +0000
Message-ID: <435081.patch.ec5b4c727547@nixpkgs.nixlore.dev>
In-Reply-To: <435081@nixpkgs.nixlore.dev>
References: <435081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435081/commits/ec5b4c7275477b8be8fa1268ef1561590f7c5a8b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/mkshell/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
index ad34882b3891..0ddecd8ba09f 100644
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
