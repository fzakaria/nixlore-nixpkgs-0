From: "Darcy Owens" <owens.darcy67@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fabricmanager: refactored a check to exist in the checkPhase
Date: Sat, 07 Feb 2026 06:25:19 +0000
Message-ID: <487858.patch.e05dbcb25c4d@nixpkgs.nixlore.dev>
In-Reply-To: <487858@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858/commits/e05dbcb25c4d97ede975bf46751650fdcf5d8458
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables checkPhase and moves an ldd check to exist in checkPhase, rather than the installPhase.
---
 pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index 8afa67277f99..845f97cd721a 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
   phases = [
     "unpackPhase"
     "installPhase"
+    "checkPhase"
     "installCheckPhase"
   ];
 
@@ -58,10 +59,12 @@ stdenv.mkDerivation rec {
       mv $d $out/.
     done
     patchShebangs $out/bin
+  '';
 
-    for b in $out/bin/*;do
-      ${ldd} $b | grep -vqz "not found"
-    done
+  doCheck = true;
+
+  checkPhase = ''
+    ldd $out/bin/* | grep -v "not found"
   '';
 
   meta = {
