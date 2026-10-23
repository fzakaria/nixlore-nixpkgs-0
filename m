From: "vicgeentor" <github@vicgeentor.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.acer-wmi-battery: install modules through modules_install
Date: Fri, 23 Oct 2026 18:27:28 +0000
Message-ID: <577973.patch.01b91a7cb7ce@nixpkgs.nixlore.dev>
In-Reply-To: <577973@nixpkgs.nixlore.dev>
References: <577973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577973/commits/01b91a7cb7ce5a95b12094d8a948caa8abc50c72
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/acer-wmi-battery/default.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/acer-wmi-battery/default.nix b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
index ec989097968e..1579d887d6c8 100644
--- a/pkgs/os-specific/linux/acer-wmi-battery/default.nix
+++ b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
@@ -24,7 +24,12 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ pahole ];
 
-  makeFlags = kernelModuleMakeFlags;
+  makeFlags = kernelModuleMakeFlags ++ [
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/drivers/platform/x86"
+    "INSTALL_MOD_STRIP=1"
+    "DEPMOD=true"
+  ];
 
   postPatch = ''
     substituteInPlace Makefile \
@@ -33,13 +38,13 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  installPhase = ''
-    runHook preInstall
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
 
-    install -Dm444 -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86 *.ko
-
-    runHook postInstall
-  '';
+  installTargets = [ "modules_install" ];
 
   meta = {
     description = "Driver for the Acer WMI battery health control interface";
