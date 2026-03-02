From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linuxPackages.nvidiaPackages.dc_5{3,7}5.fabricmanager: use a checkPhase for ldd | grep checks
Date: Mon, 02 Mar 2026 15:00:43 +0000
Message-ID: <495862.patch.feb1d11988e5@nixpkgs.nixlore.dev>
In-Reply-To: <495862@nixpkgs.nixlore.dev>
References: <495862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495862/commits/feb1d11988e509130ff33deb9e13e4750de50612
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Darcy Owens <owens.darcy67@gmail.com>
---
 pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index 1348ac23f8f0..103e1e250442 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -47,10 +47,17 @@ stdenv.mkDerivation rec {
       mv $d $out/.
     done
     patchShebangs $out/bin
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
 
     for b in $out/bin/*;do
       ${ldd} $b | grep -vqz "not found"
     done
+
+    runHook postCheck
   '';
   # Default stdenv fixup shrinkings cause undefined symbols when trying to run
   # meta.mainProgram
