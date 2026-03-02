From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] linuxPackages.nvidiaPackages.dc_5{3,7}5.fabricmanager: dontFixup
Date: Mon, 02 Mar 2026 15:00:42 +0000
Message-ID: <495862.patch.6201de845d44@nixpkgs.nixlore.dev>
In-Reply-To: <495862@nixpkgs.nixlore.dev>
References: <495862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495862/commits/6201de845d44b8d15a141f1332474540e76d0874
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index 4d4e61a5942f..1348ac23f8f0 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -52,6 +52,9 @@ stdenv.mkDerivation rec {
       ${ldd} $b | grep -vqz "not found"
     done
   '';
+  # Default stdenv fixup shrinkings cause undefined symbols when trying to run
+  # meta.mainProgram
+  dontFixup = true;
 
   meta = {
     homepage = "https://www.nvidia.com/object/unix.html";
