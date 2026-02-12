From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcmciautils: rename from pcmciaUtils
Date: Thu, 12 Feb 2026 04:17:58 +0000
Message-ID: <489666.patch.23b47864faa7@nixpkgs.nixlore.dev>
In-Reply-To: <489666@nixpkgs.nixlore.dev>
References: <489666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489666/commits/23b47864faa7da93016a145bfc1311ab92f7a9b0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 nixos/modules/hardware/pcmcia.nix       |  6 +-
 pkgs/by-name/pc/pcmciaUtils/package.nix | 77 ------------------------
 pkgs/by-name/pc/pcmciautils/package.nix | 78 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 +
 4 files changed, 82 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/by-name/pc/pcmciaUtils/package.nix
 create mode 100644 pkgs/by-name/pc/pcmciautils/package.nix

diff --git a/nixos/modules/hardware/pcmcia.nix b/nixos/modules/hardware/pcmcia.nix
index 9f289b029463..955a039a3096 100644
--- a/nixos/modules/hardware/pcmcia.nix
+++ b/nixos/modules/hardware/pcmcia.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  pcmciaUtils = pkgs.pcmciaUtils.overrideAttrs {
+  pcmciautils = pkgs.pcmciautils.overrideAttrs {
     inherit (config.hardware.pcmcia) firmware config;
   };
 in
@@ -48,9 +48,9 @@ in
 
     boot.kernelModules = [ "pcmcia" ];
 
-    services.udev.packages = [ pcmciaUtils ];
+    services.udev.packages = [ pcmciautils ];
 
-    environment.systemPackages = [ pcmciaUtils ];
+    environment.systemPackages = [ pcmciautils ];
 
   };
 
diff --git a/pkgs/by-name/pc/pcmciaUtils/package.nix b/pkgs/by-name/pc/pcmciaUtils/package.nix
deleted file mode 100644
index 9bdd4c1ecc11..000000000000
--- a/pkgs/by-name/pc/pcmciaUtils/package.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  config,
-  lib,
-  stdenv,
-  fetchurl,
-  bison,
-  flex,
-  sysfsutils,
-  kmod,
-  udev,
-  udevCheckHook,
-  firmware ? config.pcmciaUtils.firmware or [ ], # Special pcmcia cards.
-  configOpts ? config.pcmciaUtils.config or null, # Special hardware (map memory & port & irq)
-}: # used to generate postInstall script.
-
-# FIXME: should add an option to choose between hotplug and udev.
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pcmciautils";
-  version = "018";
-
-  src = fetchurl {
-    url = "https://kernel.org/pub/linux/utils/kernel/pcmcia/pcmciautils-${finalAttrs.version}.tar.gz";
-    sha256 = "0sfm3w2n73kl5w7gb1m6q8gy5k4rgwvzz79n6yhs9w3sag3ix8sk";
-  };
-
-  buildInputs = [
-    udev
-    bison
-    sysfsutils
-    kmod
-    flex
-  ];
-
-  nativeBuildInputs = [
-    udevCheckHook
-  ];
-
-  doInstallCheck = true;
-
-  patchPhase = ''
-    sed -i "
-      s,/sbin/modprobe,${kmod}&,;
-      s,/lib/udev/,$out/sbin/,;
-      s,__UDEVHELPERDIR__/,$out/lib/udev/,;
-    " udev/* # fix-color */
-    sed -i "
-      s,/lib/firmware,$out&,;
-      s,/etc/pcmcia,$out&,;
-    " src/{startup.c,pcmcia-check-broken-cis.c} # fix-color */
-  ''
-  + (lib.optionalString (firmware == [ ]) ''sed -i "s,STARTUP = true,STARTUP = false," Makefile'')
-  + (lib.optionalString (configOpts != null) "ln -sf ${configOpts} ./config/config.opts");
-
-  makeFlags = [ "LEX=flex" ];
-  installFlags = [
-    "INSTALL=install"
-    "DESTDIR=${placeholder "out"}"
-  ];
-  postInstall = lib.concatMapStrings (path: ''
-    for f in : $(find ${path} -type f); do
-      test "$f" == ":" && continue;
-      mkdir -p $(dirname $out/lib/firmware/$\{f#${path}});
-      ln -s $f $out/lib/firmware/$\{f#${path}};
-    done;
-  '') firmware;
-
-  meta = {
-    homepage = "https://www.kernel.org/pub/linux/utils/kernel/pcmcia/";
-    longDescription = "
-      PCMCIAutils contains the initialization tools necessary to allow
-      the PCMCIA subsystem to behave (almost) as every other
-      hotpluggable bus system.
-    ";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/pc/pcmciautils/package.nix b/pkgs/by-name/pc/pcmciautils/package.nix
new file mode 100644
index 000000000000..4d6f8f0287da
--- /dev/null
+++ b/pkgs/by-name/pc/pcmciautils/package.nix
@@ -0,0 +1,78 @@
+{
+  config,
+  lib,
+  stdenv,
+  fetchurl,
+  bison,
+  flex,
+  sysfsutils,
+  kmod,
+  udev,
+  udevCheckHook,
+  # config.pcmciaUtils as backwards compat for renamed package
+  firmware ? config.pcmcia-utils.firmware or config.pcmciaUtils.firmware or [ ], # Special pcmcia cards.
+  configOpts ? config.pcmcia-utils.config or config.pcmciaUtils.config or null, # Special hardware (map memory & port & irq)
+}: # used to generate postInstall script.
+
+# FIXME: should add an option to choose between hotplug and udev.
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pcmciautils";
+  version = "018";
+
+  src = fetchurl {
+    url = "https://kernel.org/pub/linux/utils/kernel/pcmcia/pcmciautils-${finalAttrs.version}.tar.gz";
+    sha256 = "0sfm3w2n73kl5w7gb1m6q8gy5k4rgwvzz79n6yhs9w3sag3ix8sk";
+  };
+
+  buildInputs = [
+    udev
+    bison
+    sysfsutils
+    kmod
+    flex
+  ];
+
+  nativeBuildInputs = [
+    udevCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  patchPhase = ''
+    sed -i "
+      s,/sbin/modprobe,${kmod}&,;
+      s,/lib/udev/,$out/sbin/,;
+      s,__UDEVHELPERDIR__/,$out/lib/udev/,;
+    " udev/* # fix-color */
+    sed -i "
+      s,/lib/firmware,$out&,;
+      s,/etc/pcmcia,$out&,;
+    " src/{startup.c,pcmcia-check-broken-cis.c} # fix-color */
+  ''
+  + (lib.optionalString (firmware == [ ]) ''sed -i "s,STARTUP = true,STARTUP = false," Makefile'')
+  + (lib.optionalString (configOpts != null) "ln -sf ${configOpts} ./config/config.opts");
+
+  makeFlags = [ "LEX=flex" ];
+  installFlags = [
+    "INSTALL=install"
+    "DESTDIR=${placeholder "out"}"
+  ];
+  postInstall = lib.concatMapStrings (path: ''
+    for f in : $(find ${path} -type f); do
+      test "$f" == ":" && continue;
+      mkdir -p $(dirname $out/lib/firmware/$\{f#${path}});
+      ln -s $f $out/lib/firmware/$\{f#${path}};
+    done;
+  '') firmware;
+
+  meta = {
+    homepage = "https://www.kernel.org/pub/linux/utils/kernel/pcmcia/";
+    longDescription = "
+      PCMCIAutils contains the initialization tools necessary to allow
+      the PCMCIA subsystem to behave (almost) as every other
+      hotpluggable bus system.
+    ";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..44291cf4d050 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1473,6 +1473,7 @@ mapAliases {
   patchelfStable = throw "'patchelfStable' has been renamed to/replaced by 'patchelf'"; # Converted to throw 2025-10-27
   path-of-building = lib.warnOnInstantiate "'path-of-building' has been replaced by 'rusty-path-of-building'" rusty-path-of-building; # Added 2025-10-30
   paup = throw "'paup' has been renamed to/replaced by 'paup-cli'"; # Converted to throw 2025-10-27
+  pcmciaUtils = warnAlias "'pcmciaUtils' has been renamed to 'pcmciautils'" pcmciautils; # Added 2026-02-12
   pcp = throw "'pcp' has been removed because the upstream repo was archived and it hasn't been updated since 2021"; # Added 2025-09-23
   pcre16 = throw "'pcre16' has been removed because it is obsolete. Consider migrating to 'pcre2' instead."; # Added 2025-05-29
   pcsctools = throw "'pcsctools' has been renamed to/replaced by 'pcsc-tools'"; # Converted to throw 2025-10-27
