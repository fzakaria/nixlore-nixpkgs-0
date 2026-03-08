From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jetbrains.jdk: add darwin support
Date: Sun, 08 Mar 2026 10:07:01 +0000
Message-ID: <497855.patch.34cc92c4b62b@nixpkgs.nixlore.dev>
In-Reply-To: <497855@nixpkgs.nixlore.dev>
References: <497855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497855/commits/34cc92c4b62b02a539a808941ec4ced0ec5495fa
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: I have added a TODO to remove x86_64 darwin support, for more info
please see https://github.com/NixOS/nixpkgs/pull/492160 about the
deprecation.
---
 .../compilers/jetbrains-jdk/common.nix        | 98 +++++++++++++------
 .../compilers/jetbrains-jdk/default.nix       |  2 +
 2 files changed, 68 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index ec2e3b70cf5d..07137b512535 100644
--- a/pkgs/development/compilers/jetbrains-jdk/common.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/common.nix
@@ -26,6 +26,7 @@
   wayland,
   udev,
   fontconfig,
+  darwin,
   debugBuild ? false,
   withJcef ? true,
 }:
@@ -36,6 +37,7 @@
   sourceDateEpoch,
   srcHash,
   jcefPackage ? null,
+  xcodePackage,
   extraBuildPhase ? "",
   vendorVersionString ? null,
   extraConfigureFlags ? [ ],
@@ -50,11 +52,19 @@ let
     {
       "aarch64-linux" = "aarch64";
       "x86_64-linux" = "x64";
+      "aarch64-darwin" = "aarch64";
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   cpu = stdenv.hostPlatform.parsed.cpu.name;
   version = "${javaVersion}-b${build}";
   openjdkTag = "jbr-release-${javaVersion}b${build}";
+
+  jcefDestName = if stdenv.hostPlatform.isDarwin then "jcef_mac" else "jcef_linux_${arch}";
+  mkimagesSh =
+    if stdenv.hostPlatform.isDarwin then
+      "./jb/project/tools/mac/scripts/mkimages.sh"
+    else
+      "./jb/project/tools/linux/scripts/mkimages_${arch}.sh";
 in
 jdk.overrideAttrs (oldAttrs: {
   pname = "jetbrains-jdk" + lib.optionalString withJcef "-jcef";
@@ -80,12 +90,22 @@ jdk.overrideAttrs (oldAttrs: {
 
   patches = [ ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    sed -i '40i\--with-xcode-path="${xcodePackage}" \\' ./jb/project/tools/mac/scripts/mkimages.sh
+    # See https://github.com/JetBrains/JetBrainsRuntime/issues/461
+    sed \
+      -e 's/C_O_FLAG_HIGHEST_JVM="-O3"/C_O_FLAG_HIGHEST_JVM="-O1"/g' \
+      -e 's/C_O_FLAG_HIGHEST="-O3"/C_O_FLAG_HIGHEST="-O1"/g' \
+      -e 's/C_O_FLAG_HI="-O3"/C_O_FLAG_HI="-O1"/g' \
+      -i make/autoconf/flags-cflags.m4
+  '';
+
   dontConfigure = true;
 
   buildPhase = ''
     runHook preBuild
 
-    ${lib.optionalString withJcef "cp -r ${jcefPackage} jcef_linux_${arch}"}
+    ${lib.optionalString withJcef "cp -r ${jcefPackage} ${jcefDestName}"}
     ${extraBuildPhase}
 
     sed \
@@ -116,17 +136,15 @@ jdk.overrideAttrs (oldAttrs: {
     ${lib.concatMapStringsSep "\n" (flag: ''realConfigureFlags+=("${flag}")'') extraConfigureFlags}
 
     echo "computed configure flags: ''${realConfigureFlags[*]}"
-    substituteInPlace jb/project/tools/linux/scripts/mkimages_${arch}.sh --replace-fail "STATIC_CONF_ARGS" "STATIC_CONF_ARGS ''${realConfigureFlags[*]}"
+    substituteInPlace ${mkimagesSh} --replace-fail "STATIC_CONF_ARGS" "STATIC_CONF_ARGS ''${realConfigureFlags[*]}"
 
     sed \
         -e "s/create_image_bundle \"jb/#/" \
         -e "s/echo Creating /exit 0 #/" \
-        -i jb/project/tools/linux/scripts/mkimages_${arch}.sh
+        -i ${mkimagesSh}
 
     patchShebangs .
-    ./jb/project/tools/linux/scripts/mkimages_${arch}.sh ${build} ${
-      if debugBuild then "fd" else (if withJcef then "jcef" else "nomod")
-    }
+    ${mkimagesSh} ${build} ${if debugBuild then "fd" else (if withJcef then "jcef" else "nomod")}
 
     runHook postBuild
   '';
@@ -137,18 +155,19 @@ jdk.overrideAttrs (oldAttrs: {
       debugSuffix = if debugBuild then "-fastdebug" else "";
       jcefSuffix = if debugBuild || !withJcef then "" else "_jcef";
       jbrsdkDir = "jbrsdk${jcefSuffix}-${javaVersion}-linux-${arch}${debugSuffix}-b${build}";
+      os = if stdenv.hostPlatform.isDarwin then "macosx" else "linux";
     in
     ''
       runHook preInstall
 
-      mv build/linux-${cpu}-server-${buildType}/images/jdk/man build/linux-${cpu}-server-${buildType}/images/${jbrsdkDir}
-      rm -rf build/linux-${cpu}-server-${buildType}/images/jdk
-      mv build/linux-${cpu}-server-${buildType}/images/${jbrsdkDir} build/linux-${cpu}-server-${buildType}/images/jdk
+      mv build/${os}-${cpu}-server-${buildType}/images/jdk/man build/${os}-${cpu}-server-${buildType}/images/${jbrsdkDir}
+      rm -rf build/${os}-${cpu}-server-${buildType}/images/jdk
+      mv build/${os}-${cpu}-server-${buildType}/images/${jbrsdkDir} build/${os}-${cpu}-server-${buildType}/images/jdk
     ''
     + oldAttrs.installPhase
     + "runHook postInstall";
 
-  postInstall = lib.optionalString withJcef ''
+  postInstall = lib.optionalString (withJcef && stdenv.hostPlatform.isLinux) ''
     chmod +x $out/lib/openjdk/lib/chrome-sandbox
   '';
 
@@ -157,25 +176,29 @@ jdk.overrideAttrs (oldAttrs: {
   postFixup = ''
     # Build the set of output library directories to rpath against
     LIBDIRS="${
-      lib.makeLibraryPath [
-        libxdamage
-        libxxf86vm
-        libxrandr
-        libxi
-        libxcursor
-        libxrender
-        libx11
-        libxext
-        libxkbcommon
-        libxcb
-        nss
-        nspr
-        libdrm
-        libgbm
-        wayland
-        udev
-        fontconfig
-      ]
+      lib.makeLibraryPath (
+        [
+          libxdamage
+          libxxf86vm
+          libxrandr
+          libxi
+          libxcursor
+          libxrender
+          libx11
+          libxext
+          libxkbcommon
+          libxcb
+          nss
+          nspr
+          fontconfig
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          udev
+          libgbm
+          libdrm
+          wayland
+        ]
+      )
     }"
     for output in ${lib.concatStringsSep " " oldAttrs.outputs}; do
       if [ "$output" = debug ]; then continue; fi
@@ -202,13 +225,23 @@ jdk.overrideAttrs (oldAttrs: {
     shaderc # glslc
   ]
   ++ extraNativeBuildInputs
-  ++ oldAttrs.nativeBuildInputs;
+  ++ oldAttrs.nativeBuildInputs
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.bootstrap_cmds
+    darwin.xattr
+    xcodePackage
+  ];
 
   buildInputs = [
     vulkan-headers
   ]
   ++ extraBuildInputs
-  ++ oldAttrs.buildInputs or [ ];
+  ++ oldAttrs.buildInputs or [ ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.bootstrap_cmds
+    darwin.xattr
+    xcodePackage
+  ];
 
   meta = {
     description = "OpenJDK fork to better support Jetbrains's products";
@@ -226,8 +259,9 @@ jdk.overrideAttrs (oldAttrs: {
     inherit (jdk.meta) license mainProgram;
     maintainers = with lib.maintainers; [
       aoli-al
+      eveeifyeve # Darwin
     ];
 
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 3ac13b17a69e..a0d227671117 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -10,6 +10,7 @@
   wayland-protocols,
   libxkbcommon,
   speechd-minimal,
+  darwin,
 }:
 
 let
@@ -41,6 +42,7 @@ callPackage ./common.nix
     sourceDateEpoch = 1780959777;
     srcHash = "sha256-N+7D++Cxu0RGWChEWW8gtNz7E2I8qM2AFbXv4luAXto=";
     jcefPackage = jetbrains.jcef;
+    xcodePackage = darwin.xcode_16_2;
     extraBuildPhase = ''
       cp -r ${gtk-protocols.out} gtk-shell.xml
 
