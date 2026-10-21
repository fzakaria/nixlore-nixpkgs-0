From: "smudge" <189092906+smudgebun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.gcadapter-oc-kmod: install module through modules_install
Date: Wed, 21 Oct 2026 17:14:47 +0000
Message-ID: <576926.patch.f4c50d90e481@nixpkgs.nixlore.dev>
In-Reply-To: <576926@nixpkgs.nixlore.dev>
References: <576926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576926/commits/f4c50d90e481083a4677fbc13722a2cbebe9bc3b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/gcadapter-oc-kmod/default.nix            | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix b/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
index e269916674d3..57c26231b51c 100644
--- a/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
+++ b/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
@@ -24,12 +24,18 @@ stdenv.mkDerivation {
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KERNEL_SOURCE_DIR=${kernel.dev}/${kerneldir}/build"
-    "INSTALL_MOD_PATH=$(out)"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=extra"
+    "INSTALL_MOD_STRIP=1"
+    "DEPMOD=true"
   ];
 
-  installPhase = ''
-    install -D {,$out/${kerneldir}/extra/}gcadapter_oc.ko
-  '';
+  installTargets = [ "modules_install" ];
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
 
   meta = {
     description = "Kernel module for overclocking the Nintendo Wii U/Mayflash GameCube adapter";
