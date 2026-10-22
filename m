From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ena: Use kernel make rules
Date: Thu, 22 Oct 2026 08:08:11 +0000
Message-ID: <577223.patch.3032fceeeaf4@nixpkgs.nixlore.dev>
In-Reply-To: <577223@nixpkgs.nixlore.dev>
References: <577223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577223/commits/3032fceeeaf48c377380a099c7fad36e58f0b34e
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ena/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index 9a4b09eaacf3..276592860c02 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ena";
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
   src = fetchFromGitHub {
     owner = "amzn";
     repo = "amzn-drivers";
@@ -34,13 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
-  makeFlags = kernelModuleMakeFlags;
 
   env.KERNEL_BUILD_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
   postPatch = ''
     substituteInPlace kernel/linux/ena/configure.sh --replace-fail '^HOSTCC' '^CC'
   '';
+
   configurePhase = ''
     runHook preConfigure
     cd kernel/linux/ena
@@ -48,13 +52,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postConfigure
   '';
 
+  installFlags = kernelModuleMakeFlags ++ [
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+  ];
+
   installPhase = ''
     runHook preInstall
-    $STRIP -S ena.ko
-    dest=$out/lib/modules/${kernel.modDirVersion}/misc
-    mkdir -p $dest
-    cp ena.ko $dest/
-    xz $dest/ena.ko
+    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd) modules_install \
+      "''${makeFlags[@]}" "''${installFlags[@]}"
     runHook postInstall
   '';
 
