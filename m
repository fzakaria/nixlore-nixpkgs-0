From: "Sewer56" <sewer56lol@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: add FHS support
Date: Tue, 05 Aug 2025 08:34:54 +0000
Message-ID: <431116.patch.7b7532dbecc2@nixpkgs.nixlore.dev>
In-Reply-To: <431116@nixpkgs.nixlore.dev>
References: <431116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431116/commits/7b7532dbecc293188fef93714f7b69f23056ed14
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds buildFHSEnv variants for all JetBrains IDEs on Linux, allowing people to opt into using an FHS-like environment whenever required by the software being developed.

Each product now exposes:
- .fhs: FHS environment with default dependencies
- .fhsWithPackages: FHS environment with additional packages

The FHS environment includes common dependencies like .NET runtime libraries, Xorg components (e.g. for AvaloniaUI), browser dependencies for plugins, and misc development tools.

Testing: All JetBrains IDEs can be run with `nixpkgs.jetbrains.<product>-fhs`

I tested with:
```
(jetbrains.aqua-fhs.override {forceWayland = true;})
(jetbrains.clion-fhs.override {forceWayland = true;})
(jetbrains.datagrip-fhs.override {forceWayland = true;})
(jetbrains.dataspell-fhs.override {forceWayland = true;})
(jetbrains.gateway-fhs.override {forceWayland = true;})
(jetbrains.goland-fhs.override {forceWayland = true;})
(jetbrains.idea-community-fhs.override {forceWayland = true;})
(jetbrains.idea-ultimate-fhs.override {forceWayland = true;})
(jetbrains.mps-fhs.override {forceWayland = true;})
(jetbrains.phpstorm-fhs.override {forceWayland = true;})
(jetbrains.pycharm-community-fhs.override {forceWayland = true;})
(jetbrains.pycharm-professional-fhs.override {forceWayland = true;})
(jetbrains.rider-fhs.override {forceWayland = true;})
(jetbrains.ruby-mine-fhs.override {forceWayland = true;})
(jetbrains.rust-rover-fhs.override {forceWayland = true;})
(jetbrains.webstorm-fhs.override {forceWayland = true;})
(jetbrains.writerside-fhs.override {forceWayland = true;})
```
---
 .../editors/jetbrains/bin/linux.nix           |   7 +-
 .../editors/jetbrains/default.nix             | 172 ++++++++++++------
 .../editors/jetbrains/fhs-env.nix             | 100 ++++++++++
 3 files changed, 222 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/fhs-env.nix

diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
index 3d8402e1da0f..0dcec54ab7cb 100644
--- a/pkgs/applications/editors/jetbrains/bin/linux.nix
+++ b/pkgs/applications/editors/jetbrains/bin/linux.nix
@@ -19,7 +19,6 @@
   vmopts ? null,
   glibcLocales,
 }:
-
 {
   pname,
   product,
@@ -37,13 +36,11 @@
   extraBuildInputs ? [ ],
   ...
 }@args:
-
 let
   loName = lib.toLower productShort;
   hiName = lib.toUpper productShort;
   vmoptsName = loName + lib.optionalString stdenv.hostPlatform.is64bit "64" + ".vmoptions";
 in
-
 with stdenv;
 lib.makeOverridable mkDerivation (
   rec {
@@ -94,14 +91,14 @@ lib.makeOverridable mkDerivation (
         fi
       fi
       echo -Djna.library.path=${
-        lib.makeLibraryPath ([
+        lib.makeLibraryPath [
           libsecret
           e2fsprogs
           libnotify
           # Required for Help -> Collect Logs
           # in at least rider and goland
           udev
-        ])
+        ]
       } >> $vmopts_file
     '';
 
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index b3e504f12cdb..9403050c62fb 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -4,13 +4,12 @@ let
   ideInfo = builtins.fromJSON (builtins.readFile ./bin/ides.json);
   versions = builtins.fromJSON (builtins.readFile ./bin/versions.json);
 in
-
 {
   lib,
   stdenv,
   callPackage,
   fetchurl,
-
+  buildFHSEnv,
   jdk,
   zlib,
   python3,
@@ -31,15 +30,12 @@ in
   xz,
   xorg,
   libGL,
-
   libICE,
   libSM,
   libX11,
-
   vmopts ? null,
   forceWayland ? false,
 }:
-
 let
   inherit (stdenv.hostPlatform) system;
 
@@ -80,53 +76,86 @@ let
       extraBuildInputs ? [ ],
       extraTests ? { },
     }:
-    mkJetBrainsProductCore {
-      inherit
-        pname
-        extraLdPath
-        jdk
-        ;
-      extraBuildInputs =
-        extraBuildInputs
-        ++ [ stdenv.cc.cc ]
-        ++ lib.optionals stdenv.hostPlatform.isLinux [
-          fontconfig
-          libGL
-          libX11
-        ];
-      extraWrapperArgs =
-        extraWrapperArgs
-        ++ lib.optionals (stdenv.hostPlatform.isLinux && forceWayland) [
-          ''--add-flags "\''${WAYLAND_DISPLAY:+-Dawt.toolkit.name=WLToolkit}"''
-        ];
-      src =
-        if fromSource then
-          communitySources."${pname}"
-        else
-          fetchurl {
-            url = products."${pname}".url;
-            sha256 = products."${pname}".sha256;
-          };
-      version = if fromSource then communitySources."${pname}".version else products."${pname}".version;
-      buildNumber =
-        if fromSource then communitySources."${pname}".buildNumber else products."${pname}".build_number;
-      inherit (ideInfo."${pname}") wmClass product;
-      productShort = ideInfo."${pname}".productShort or ideInfo."${pname}".product;
-      meta = mkMeta ideInfo."${pname}".meta fromSource;
-      passthru.tests = extraTests // {
-        plugins = callPackage ./plugins/tests.nix { ideName = pname; };
+    let
+      basePackage = mkJetBrainsProductCore {
+        inherit
+          pname
+          extraLdPath
+          jdk
+          ;
+        extraBuildInputs =
+          extraBuildInputs
+          ++ [ stdenv.cc.cc ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [
+            fontconfig
+            libGL
+            libX11
+          ];
+        extraWrapperArgs =
+          extraWrapperArgs
+          ++ lib.optionals (stdenv.hostPlatform.isLinux && forceWayland) [
+            ''--add-flags "\''${WAYLAND_DISPLAY:+-Dawt.toolkit.name=WLToolkit}"''
+          ];
+        src =
+          if fromSource then
+            communitySources."${pname}"
+          else
+            fetchurl {
+              url = products."${pname}".url;
+              sha256 = products."${pname}".sha256;
+            };
+        version = if fromSource then communitySources."${pname}".version else products."${pname}".version;
+        buildNumber =
+          if fromSource then communitySources."${pname}".buildNumber else products."${pname}".build_number;
+        inherit (ideInfo."${pname}") wmClass product;
+        productShort = ideInfo."${pname}".productShort or ideInfo."${pname}".product;
+        meta = mkMeta ideInfo."${pname}".meta fromSource;
+        passthru.tests = extraTests // {
+          plugins = callPackage ./plugins/tests.nix { ideName = pname; };
+        };
+        libdbm =
+          if ideInfo."${pname}".meta.isOpenSource then
+            communitySources."${pname}".libdbm
+          else
+            communitySources.idea-community.libdbm;
+        fsnotifier =
+          if ideInfo."${pname}".meta.isOpenSource then
+            communitySources."${pname}".fsnotifier
+          else
+            communitySources.idea-community.fsnotifier;
       };
-      libdbm =
-        if ideInfo."${pname}".meta.isOpenSource then
-          communitySources."${pname}".libdbm
-        else
-          communitySources.idea-community.libdbm;
-      fsnotifier =
-        if ideInfo."${pname}".meta.isOpenSource then
-          communitySources."${pname}".fsnotifier
-        else
-          communitySources.idea-community.fsnotifier;
-    };
+    in
+    # Add FHS support using overrideAttrs (Linux only)
+    basePackage.overrideAttrs (
+      finalAttrs: oldAttrs: {
+        passthru =
+          oldAttrs.passthru
+          // lib.optionalAttrs stdenv.hostPlatform.isLinux (
+            let
+              fhsEnv = callPackage ./fhs-env.nix { inherit buildFHSEnv; };
+            in
+            {
+              fhs = fhsEnv {
+                product = finalAttrs.finalPackage;
+                pname = basePackage.pname;
+                version = basePackage.version;
+                meta = basePackage.meta;
+                executableName = basePackage.pname;
+              };
+              fhsWithPackages =
+                f:
+                fhsEnv {
+                  product = finalAttrs.finalPackage;
+                  pname = basePackage.pname;
+                  version = basePackage.version;
+                  meta = basePackage.meta;
+                  executableName = basePackage.pname;
+                  extraTargetPkgs = f;
+                };
+            }
+          );
+      }
+    );
 
   communitySources = callPackage ./source { };
 
@@ -189,6 +218,8 @@ rec {
       lldb
     ];
   };
+  aqua-fhs = if stdenv.hostPlatform.isLinux then aqua.fhs else null;
+  aqua-fhsWithPackages = if stdenv.hostPlatform.isLinux then aqua.fhsWithPackages else null;
 
   clion =
     (mkJetBrainsProduct {
@@ -222,10 +253,14 @@ rec {
           ${patchSharedLibs}
         '';
       });
+  clion-fhs = if stdenv.hostPlatform.isLinux then clion.fhs else null;
+  clion-fhsWithPackages = if stdenv.hostPlatform.isLinux then clion.fhsWithPackages else null;
 
   datagrip = mkJetBrainsProduct {
     pname = "datagrip";
   };
+  datagrip-fhs = if stdenv.hostPlatform.isLinux then datagrip.fhs else null;
+  datagrip-fhsWithPackages = if stdenv.hostPlatform.isLinux then datagrip.fhsWithPackages else null;
 
   dataspell =
     let
@@ -241,11 +276,15 @@ rec {
         libr
       ];
     };
+  dataspell-fhs = if stdenv.hostPlatform.isLinux then dataspell.fhs else null;
+  dataspell-fhsWithPackages = if stdenv.hostPlatform.isLinux then dataspell.fhsWithPackages else null;
 
   gateway = mkJetBrainsProduct {
     pname = "gateway";
     extraBuildInputs = [ libgcc ];
   };
+  gateway-fhs = if stdenv.hostPlatform.isLinux then gateway.fhs else null;
+  gateway-fhsWithPackages = if stdenv.hostPlatform.isLinux then gateway.fhsWithPackages else null;
 
   goland =
     (mkJetBrainsProduct {
@@ -267,6 +306,8 @@ rec {
             chmod +x $out/goland/plugins/go-plugin/lib/dlv/linux/dlv
           '';
       });
+  goland-fhs = if stdenv.hostPlatform.isLinux then goland.fhs else null;
+  goland-fhsWithPackages = if stdenv.hostPlatform.isLinux then goland.fhsWithPackages else null;
 
   idea-community-bin = buildIdea {
     pname = "idea-community";
@@ -282,6 +323,9 @@ rec {
       idea-community-bin
     else
       idea-community-src;
+  idea-community-fhs = if stdenv.hostPlatform.isLinux then idea-community.fhs else null;
+  idea-community-fhsWithPackages =
+    if stdenv.hostPlatform.isLinux then idea-community.fhsWithPackages else null;
 
   idea-ultimate = buildIdea {
     pname = "idea-ultimate";
@@ -290,8 +334,13 @@ rec {
       musl
     ];
   };
+  idea-ultimate-fhs = if stdenv.hostPlatform.isLinux then idea-ultimate.fhs else null;
+  idea-ultimate-fhsWithPackages =
+    if stdenv.hostPlatform.isLinux then idea-ultimate.fhsWithPackages else null;
 
   mps = mkJetBrainsProduct { pname = "mps"; };
+  mps-fhs = if stdenv.hostPlatform.isLinux then mps.fhs else null;
+  mps-fhsWithPackages = if stdenv.hostPlatform.isLinux then mps.fhsWithPackages else null;
 
   phpstorm = mkJetBrainsProduct {
     pname = "phpstorm";
@@ -299,6 +348,8 @@ rec {
       musl
     ];
   };
+  phpstorm-fhs = if stdenv.hostPlatform.isLinux then phpstorm.fhs else null;
+  phpstorm-fhsWithPackages = if stdenv.hostPlatform.isLinux then phpstorm.fhsWithPackages else null;
 
   pycharm-community-bin = buildPycharm { pname = "pycharm-community"; };
 
@@ -309,11 +360,17 @@ rec {
 
   pycharm-community =
     if stdenv.hostPlatform.isDarwin then pycharm-community-bin else pycharm-community-src;
+  pycharm-community-fhs = if stdenv.hostPlatform.isLinux then pycharm-community.fhs else null;
+  pycharm-community-fhsWithPackages =
+    if stdenv.hostPlatform.isLinux then pycharm-community.fhsWithPackages else null;
 
   pycharm-professional = buildPycharm {
     pname = "pycharm-professional";
     extraBuildInputs = [ musl ];
   };
+  pycharm-professional-fhs = if stdenv.hostPlatform.isLinux then pycharm-professional.fhs else null;
+  pycharm-professional-fhsWithPackages =
+    if stdenv.hostPlatform.isLinux then pycharm-professional.fhsWithPackages else null;
 
   rider =
     (mkJetBrainsProduct {
@@ -348,6 +405,8 @@ rec {
             done
           '';
       });
+  rider-fhs = if stdenv.hostPlatform.isLinux then rider.fhs else null;
+  rider-fhsWithPackages = if stdenv.hostPlatform.isLinux then rider.fhsWithPackages else null;
 
   ruby-mine = mkJetBrainsProduct {
     pname = "ruby-mine";
@@ -355,6 +414,8 @@ rec {
       musl
     ];
   };
+  ruby-mine-fhs = if stdenv.hostPlatform.isLinux then ruby-mine.fhs else null;
+  ruby-mine-fhsWithPackages = if stdenv.hostPlatform.isLinux then ruby-mine.fhsWithPackages else null;
 
   rust-rover =
     (mkJetBrainsProduct {
@@ -377,6 +438,9 @@ rec {
           ${patchSharedLibs}
         '';
       });
+  rust-rover-fhs = if stdenv.hostPlatform.isLinux then rust-rover.fhs else null;
+  rust-rover-fhsWithPackages =
+    if stdenv.hostPlatform.isLinux then rust-rover.fhsWithPackages else null;
 
   webstorm = mkJetBrainsProduct {
     pname = "webstorm";
@@ -384,6 +448,8 @@ rec {
       musl
     ];
   };
+  webstorm-fhs = if stdenv.hostPlatform.isLinux then webstorm.fhs else null;
+  webstorm-fhsWithPackages = if stdenv.hostPlatform.isLinux then webstorm.fhsWithPackages else null;
 
   writerside = mkJetBrainsProduct {
     pname = "writerside";
@@ -391,7 +457,9 @@ rec {
       musl
     ];
   };
+  writerside-fhs = if stdenv.hostPlatform.isLinux then writerside.fhs else null;
+  writerside-fhsWithPackages =
+    if stdenv.hostPlatform.isLinux then writerside.fhsWithPackages else null;
 
   plugins = callPackage ./plugins { };
-
 }
diff --git a/pkgs/applications/editors/jetbrains/fhs-env.nix b/pkgs/applications/editors/jetbrains/fhs-env.nix
new file mode 100644
index 000000000000..818b112da1b8
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/fhs-env.nix
@@ -0,0 +1,100 @@
+{ buildFHSEnv }:
+{
+  product,
+  pname,
+  version,
+  executableName,
+  extraTargetPkgs ? pkgs: [ ],
+  extraMultiPkgs ? pkgs: [ ],
+  meta,
+}:
+buildFHSEnv {
+  inherit pname version meta;
+
+  targetPkgs =
+    pkgs:
+    (with pkgs; [
+      # Generic Libraries
+      # ld-linux-x86-64-linux.so.2 and others
+      glibc
+
+      # Libraries for GUI Applications.
+      # Note(sewer56): These are currently derived from the minimal set required to run AvaloniaUI
+      # on .NET (Rider). Although unlikely, there is still a possibility of there being more in the
+      # future for other UI frameworks.
+      udev
+      alsa-lib
+      fontconfig
+      glew
+
+      # X11 libraries for Avalonia
+      xorg.libX11
+      xorg.libICE
+      xorg.libSM
+      xorg.libXi
+      xorg.libXcursor
+      xorg.libXext
+      xorg.libXrandr
+
+      # unpatched dotnet binaries
+      # https://learn.microsoft.com/en-us/dotnet/core/install/linux-scripted-manual#dependencies
+      curl
+      icu
+      libunwind
+      libuuid
+      lttng-ust
+      openssl
+      zlib
+
+      # mono
+      krb5
+
+      # Needed for plugins which ship standalone browser binaries such as
+      # anything based on Puppeteer https://pptr.dev .
+      # Related: https://github.com/NixOS/nixpkgs/pull/430254
+      glib
+      nspr
+      nss
+      dbus
+      at-spi2-atk
+      cups
+      expat
+      libxkbcommon
+      xorg.libXcomposite
+      xorg.libXdamage
+      xorg.libxcb
+      xorg.libXfixes
+      cairo
+      pango
+      libgbm
+      libudev0-shim
+    ])
+    ++ (extraTargetPkgs pkgs);
+
+  multiPkgs =
+    pkgs:
+    (with pkgs; [
+      # Avalonia & Graphical Applications
+      udev
+      alsa-lib
+    ])
+    ++ (extraMultiPkgs pkgs);
+
+  extraBwrapArgs = [
+    "--bind-try /etc/nixos/ /etc/nixos/"
+  ];
+
+  runScript = "${product}/bin/${executableName}";
+
+  extraInstallCommands = ''
+    # Symlink shared assets including icons and desktop entries
+    ln -s "${product}/share" "$out/"
+  '';
+
+  passthru = {
+    # Provide access to the unwrapped package
+    unwrapped = product;
+    inherit executableName;
+    inherit (product) pname version;
+  };
+}
