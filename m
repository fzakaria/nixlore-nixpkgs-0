From: "Ignacio Serrano" <ignic@ignic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.it87: install module through modules_install
Date: Wed, 21 Oct 2026 00:11:54 +0000
Message-ID: <576605.patch.b0fbceb7cee3@nixpkgs.nixlore.dev>
In-Reply-To: <576605@nixpkgs.nixlore.dev>
References: <576605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576605/commits/b0fbceb7cee3cff8def36d38ee7b3a02e0b74d50
X-GitHub-Login: ignic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jude <luvvlyjude@gmail.com>
---
 pkgs/os-specific/linux/it87/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
index f4c1e83d6441..a493769d99c3 100644
--- a/pkgs/os-specific/linux/it87/default.nix
+++ b/pkgs/os-specific/linux/it87/default.nix
@@ -31,7 +31,15 @@ stdenv.mkDerivation rec {
   makeFlags = kernelModuleMakeFlags ++ [
     "TARGET=${kernel.modDirVersion}"
     "KERNEL_MODULES=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
-    "MODDESTDIR=$(out)/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=updates"
+  ];
+
+  installTargets = [ "modules_install" ];
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
   ];
 
   meta = {
