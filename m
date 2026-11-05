From: "Iain Lane" <iain@orangesquash.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation: support EROFS store image compression
Date: Thu, 05 Nov 2026 23:45:58 +0000
Message-ID: <583821.patch.c2d90831e335@nixpkgs.nixlore.dev>
In-Reply-To: <583821@nixpkgs.nixlore.dev>
References: <583821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583821/commits/c2d90831e33504a663918f793bddcf4127e55b8e
X-GitHub-Login: iainlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QEMU and VZ always create uncompressed EROFS store images. Allow callers
to trade image creation time for smaller images through
virtualisation.nixStoreImageCompression. Keep compression disabled by
default.

Accept an algorithm string for its default settings, or an attribute set
with typed settings for one compressor. Support LZ4, LZ4HC, MicroLZMA,
DEFLATE, libdeflate and Zstandard. Include the normalized settings in
VZ's image cache key so changing compression rebuilds the cached image.
Keep the existing cache filenames for uncompressed images.

Check the guest kernel configuration in the host launcher before
creating a compressed image. The standard kernel configuration remains
unchanged; document the kernel customization required for MicroLZMA.
Keeping this check on the host also preserves the guest derivation when
compression changes, which matters for VZ builder bootstrapping.

Add option evaluation, image round-trip and VZ evaluation tests, plus
QEMU boot coverage for all six compressors. All pass on x86_64-linux
through nixbuild, alongside the existing QEMU store tests. Only the
MicroLZMA test guest enables an additional kernel decoder.
Manual VZ boots with LZ4 and configured Zstandard also pass.

The boot test inspects a compressible payload's on-disk size, and the
kernel checks reject missing and disabled decoders. Disabling
compression or weakening the decoder guard makes these regressions fail.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../installation/changing-config.chapter.md   |  16 +
 .../manual/release-notes/rl-2611.section.md   |   4 +
 nixos/lib/erofs-store-image.nix               |  29 ++
 .../virtualisation/nix-store-image.nix        | 157 ++++++++
 nixos/modules/virtualisation/qemu-vm.nix      |   3 +
 nixos/modules/virtualisation/vz-vm.nix        |  22 +-
 nixos/tests/all-tests.nix                     |   3 +
 nixos/tests/erofs-store-image.nix             | 354 ++++++++++++++++++
 nixos/tests/qemu-vm-store-compression.nix     |  91 +++++
 nixos/tests/vz-vm-eval.nix                    | 111 ++++++
 10 files changed, 786 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/virtualisation/nix-store-image.nix
 create mode 100644 nixos/tests/erofs-store-image.nix
 create mode 100644 nixos/tests/qemu-vm-store-compression.nix
 create mode 100644 nixos/tests/vz-vm-eval.nix

diff --git a/nixos/doc/manual/installation/changing-config.chapter.md b/nixos/doc/manual/installation/changing-config.chapter.md
index 6e44794a7062..37d13b756c56 100644
--- a/nixos/doc/manual/installation/changing-config.chapter.md
+++ b/nixos/doc/manual/installation/changing-config.chapter.md
@@ -81,6 +81,22 @@ $ nixos-rebuild build-vm
 $ ./result/bin/run-*-vm
 ```
 
+To use a compressed Nix store image for the VM, add the following to your configuration:
+
+```nix
+{
+  virtualisation.vmVariant = {
+    virtualisation.useNixStoreImage = true;
+    virtualisation.nixStoreImageCompression = "lz4";
+  };
+}
+```
+
+An algorithm name uses the compressor's default settings.
+To configure an algorithm, use an attribute set such as `{ zstd.level = 6; }`.
+Compression is disabled by default.
+QEMU creates the store image on each launch, so compression can reduce disk use at the cost of additional startup time.
+
 The VM does not have any data from your host system, so your existing
 user accounts and home directories will not be available unless you have
 set `mutableUsers = false`. Another way is to temporarily add the
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8c05099cd3f1..b1846ec58cd6 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -615,6 +615,10 @@ The above example can be migrated via the following structured code block:
 
 - `darwin.linux-builder-vz` has been added: a variant of `darwin.linux-builder` that runs the builder guest on Apple's Virtualization.framework via the new `vzvm` package, translating `x86_64-linux` builds with Rosetta instead of emulating them. Apple silicon hosts only. The guest boots on demand and powers off after 10 idle minutes, see `virtualisation.vz.idleTimeout`. As part of this, the `nixos/modules/profiles/nix-builder-vm.nix` profile has been split into the backend-neutral `nixos/modules/profiles/nix-builder.nix` and a QEMU-specific part. Existing imports of `nix-builder-vm.nix` keep working unchanged.
 
+- QEMU and VZ virtual machines can now compress their EROFS Nix store images with `virtualisation.nixStoreImageCompression`.
+  Set it to an algorithm such as `"lz4"` to use its defaults, or to an attribute set such as `{ zstd.level = 6; }` to configure the compressor.
+  Compression remains disabled by default.
+
 - [services.netbox](#opt-services.netbox.enable) has received a number of updates:
   - Default settings can now be introspected at [](#opt-services.netbox.settings).
   - Environment files can now be passed at [](#opt-services.netbox.environmentFiles).
diff --git a/nixos/lib/erofs-store-image.nix b/nixos/lib/erofs-store-image.nix
index bbd22c0c50a1..ce8c3198ac50 100644
--- a/nixos/lib/erofs-store-image.nix
+++ b/nixos/lib/erofs-store-image.nix
@@ -9,8 +9,36 @@
   label,
   # shell word the image is written to
   destination,
+  compression ? null,
+  kernelConfig ? null,
 }:
+let
+  inherit (hostPkgs) lib;
+  kernelOptions = {
+    lz4 = "EROFS_FS_ZIP";
+    lz4hc = "EROFS_FS_ZIP";
+    lzma = "EROFS_FS_ZIP_LZMA";
+    deflate = "EROFS_FS_ZIP_DEFLATE";
+    libdeflate = "EROFS_FS_ZIP_DEFLATE";
+    zstd = "EROFS_FS_ZIP_ZSTD";
+  };
+  compressor = if builtins.isString compression then { ${compression} = { }; } else compression;
+  algorithm = lib.head (lib.attrNames compressor);
+  settings = lib.filterAttrs (_: value: value != null) compressor.${algorithm};
+  compressionArgument = lib.concatStringsSep "," (
+    [ algorithm ]
+    ++ lib.mapAttrsToList (
+      name: value: "${if name == "dictionarySize" then "dictsize" else name}=${toString value}"
+    ) settings
+  );
+in
+lib.optionalString (compression != null && kernelConfig != null) ''
+  if ! ${hostPkgs.gnugrep}/bin/grep -qx 'CONFIG_${kernelOptions.${algorithm}}=y' ${lib.escapeShellArg (toString kernelConfig)}; then
+    echo 'virtualisation.nixStoreImageCompression: ${algorithm} requires CONFIG_${kernelOptions.${algorithm}}=y in the guest kernel.' >&2
+    exit 1
+  fi
 ''
++ ''
   ${hostPkgs.gnutar}/bin/tar --create \
     --absolute-names \
     --verbatim-files-from \
@@ -19,6 +47,7 @@
     --files-from ${storePaths} \
     | ${hostPkgs.erofs-utils}/bin/mkfs.erofs \
       --quiet \
+      ${lib.optionalString (compression != null) "-z ${lib.escapeShellArg compressionArgument}"} \
       --force-uid=0 \
       --force-gid=0 \
       -L ${label} \
diff --git a/nixos/modules/virtualisation/nix-store-image.nix b/nixos/modules/virtualisation/nix-store-image.nix
new file mode 100644
index 000000000000..04e5cd6b6ce0
--- /dev/null
+++ b/nixos/modules/virtualisation/nix-store-image.nix
@@ -0,0 +1,157 @@
+{
+  config,
+  lib,
+  ...
+}:
+
+let
+  compression = config.virtualisation.nixStoreImageCompression;
+
+  levelOption =
+    type:
+    lib.mkOption {
+      type = lib.types.nullOr type;
+      default = null;
+      description = ''
+        Compression level. Set to `null` to use the compressor's default.
+      '';
+    };
+
+  dictionaryOption =
+    type:
+    lib.mkOption {
+      type = lib.types.nullOr type;
+      default = null;
+      description = ''
+        Dictionary size in bytes. Set to `null` to use the compressor's default.
+      '';
+    };
+
+  powerOfTwo =
+    minimum: maximum:
+    (lib.types.addCheck (lib.types.ints.between minimum maximum) (
+      size: builtins.bitAnd size (size - 1) == 0
+    ))
+    // {
+      description = "integer between ${toString minimum} and ${toString maximum} that is a power of two";
+    };
+
+  bitOption =
+    description:
+    lib.mkOption {
+      type = lib.types.nullOr (lib.types.ints.between 0 4);
+      default = null;
+      inherit description;
+    };
+
+  compressor =
+    description: options:
+    lib.mkOption {
+      type = lib.types.submodule { inherit options; };
+      inherit description;
+    };
+
+  compressors = {
+    lz4 = compressor "Use LZ4 compression." { };
+
+    lz4hc = compressor "Use LZ4 high compression." {
+      level = levelOption (lib.types.ints.between 0 12);
+    };
+
+    lzma =
+      compressor
+        ''
+          Use MicroLZMA compression. The default NixOS kernel does not enable
+          the EROFS LZMA decoder. Use a kernel with
+          `CONFIG_EROFS_FS_ZIP_LZMA=y`, or enable `EROFS_FS_ZIP_LZMA` through
+          {option}`boot.kernelPatches` and its `structuredExtraConfig` attribute.
+        ''
+        {
+          level =
+            (levelOption (
+              lib.types.oneOf [
+                (lib.types.ints.between 0 9)
+                (lib.types.ints.between 100 109)
+              ]
+            ))
+            // {
+              description = ''
+                Compression preset: 0 to 9 for normal compression, or 100 to 109
+                for the corresponding extreme preset. Set to `null` to use the
+                compressor's default.
+              '';
+            };
+          dictionarySize = dictionaryOption (lib.types.ints.between 4096 8388608);
+          lc = bitOption ''
+            Number of literal context bits. Set to `null` to use the preset's
+            default (3). The sum of `lc` and `lp` must not exceed 4.
+          '';
+          lp = bitOption ''
+            Number of literal position bits. Set to `null` to use the preset's
+            default (0). The sum of `lc` and `lp` must not exceed 4.
+          '';
+          pb = bitOption ''
+            Number of position bits. Set to `null` to use the preset's default (2).
+          '';
+        };
+
+    deflate = compressor "Use DEFLATE compression." {
+      level = levelOption (lib.types.ints.between 1 9);
+      dictionarySize = dictionaryOption (powerOfTwo 1 32768);
+    };
+
+    libdeflate = compressor "Use DEFLATE compression through libdeflate." {
+      level = levelOption (lib.types.ints.between 0 12);
+    };
+
+    zstd = compressor "Use Zstandard compression." {
+      level = levelOption (lib.types.ints.between 0 22);
+      dictionarySize = dictionaryOption (powerOfTwo 1024 1048576);
+    };
+  };
+in
+{
+  options.virtualisation.nixStoreImageCompression = lib.mkOption {
+    type = lib.types.nullOr (
+      lib.types.coercedTo (lib.types.enum (lib.attrNames compressors)) (algorithm: {
+        ${algorithm} = { };
+      }) (lib.types.attrTag compressors)
+    );
+    default = null;
+    example = {
+      zstd = {
+        level = 6;
+        dictionarySize = 65536;
+      };
+    };
+    description = ''
+      Compression for the EROFS Nix store image used by the VM.
+      Set to `null` to disable compression, or to an algorithm name such as
+      `"lz4"` to use that compressor's default settings. An attribute set
+      selects one algorithm and configures its settings.
+
+      Compression can reduce the image size, at the cost of image creation
+      time and CPU time for decompression in the guest. The size and timing
+      differences depend on the store contents and compression settings.
+
+      QEMU creates a new image on each launch when
+      {option}`virtualisation.useNixStoreImage` is enabled. The VZ backend
+      reuses its image while the store closure and compression settings
+      remain unchanged.
+
+      Compression runs on the host when the image is created. The guest
+      kernel must support the selected compression algorithm. The launcher
+      checks the kernel configuration before creating the image.
+    '';
+  };
+
+  config.assertions = lib.optional (compression != null && compression ? lzma) {
+    assertion =
+      let
+        lc = if compression.lzma.lc == null then 3 else compression.lzma.lc;
+        lp = if compression.lzma.lp == null then 0 else compression.lzma.lp;
+      in
+      lc + lp <= 4;
+    message = "virtualisation.nixStoreImageCompression.lzma: the sum of lc and lp must not exceed 4.";
+  };
+}
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 40f9db9b7107..dc279c5f6dc1 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -176,6 +176,8 @@ let
 
       ${import ../../lib/erofs-store-image.nix {
         inherit hostPkgs;
+        compression = cfg.nixStoreImageCompression;
+        kernelConfig = config.boot.kernelPackages.kernel.configfile;
         storePaths = "${
           hostPkgs.closureInfo {
             rootPaths = [
@@ -413,6 +415,7 @@ in
     ../profiles/qemu-guest.nix
     ./disk-size-option.nix
     ./credentials-options.nix
+    ./nix-store-image.nix
     (mkRenamedOptionModule
       [
         "virtualisation"
diff --git a/nixos/modules/virtualisation/vz-vm.nix b/nixos/modules/virtualisation/vz-vm.nix
index b4bb668fd3a8..384765f75041 100644
--- a/nixos/modules/virtualisation/vz-vm.nix
+++ b/nixos/modules/virtualisation/vz-vm.nix
@@ -22,15 +22,24 @@ let
     regInfoPath
     ;
 
-  # Host-built erofs store image, named by closure hash so only a changed guest rebuilds it.
-  # A derivation is not an option: it would need the Linux builder this VM provides.
+  # Building the image in a derivation would require this VM's Linux builder.
   storeClosureInfo = hostPkgs.closureInfo {
     rootPaths = [
       config.system.build.toplevel
       regInfo
     ];
   };
-  storeImageName = "store-${lib.head (lib.splitString "-" (baseNameOf (toString storeClosureInfo)))}.img";
+  storeImageName = "store-${
+    if cfg.nixStoreImageCompression == null then
+      lib.head (lib.splitString "-" (baseNameOf (toString storeClosureInfo)))
+    else
+      builtins.hashString "sha256" (
+        builtins.toJSON {
+          closure = toString storeClosureInfo;
+          compression = cfg.nixStoreImageCompression;
+        }
+      )
+  }.img";
 
   toplevel = config.system.build.toplevel;
 
@@ -80,7 +89,10 @@ let
   staticConfigFile = hostPkgs.writeText "vzvm-config.json" (builtins.toJSON staticConfig);
 in
 {
-  imports = [ ./vm-base.nix ];
+  imports = [
+    ./vm-base.nix
+    ./nix-store-image.nix
+  ];
 
   options = {
 
@@ -337,6 +349,8 @@ in
 
                 ${import ../../lib/erofs-store-image.nix {
                   inherit hostPkgs;
+                  compression = cfg.nixStoreImageCompression;
+                  kernelConfig = config.boot.kernelPackages.kernel.configfile;
                   storePaths = "${storeClosureInfo}/store-paths";
                   label = "nix-store";
                   destination = ''"$storeImageTmp"'';
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ed7c8aa474ee..e283b3ebf470 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -623,6 +623,7 @@ in
   };
   ergo = runTest ./ergo.nix;
   ergochat = runTest ./ergochat.nix;
+  erofs-store-image = pkgs.callPackage ./erofs-store-image.nix { };
   ersatztv = runTest ./ersatztv.nix;
   espanso = import ./espanso.nix {
     inherit lib runTest;
@@ -1571,6 +1572,7 @@ in
   qemu-vm-restrictnetwork = handleTest ./qemu-vm-restrictnetwork.nix { };
   qemu-vm-shared-directories = runTest ./qemu-vm-shared-directories.nix;
   qemu-vm-store = runTest ./qemu-vm-store.nix;
+  qemu-vm-store-compression = runTest ./qemu-vm-store-compression.nix;
   qemu-vm-volatile-root = runTest ./qemu-vm-volatile-root.nix;
   qgis = handleTest ./qgis.nix { package = pkgs.qgis; };
   qgis-ltr = handleTest ./qgis.nix { package = pkgs.qgis-ltr; };
@@ -2002,6 +2004,7 @@ in
   vscode-remote-ssh = handleTestOn [ "x86_64-linux" ] ./vscode-remote-ssh.nix { };
   vscodium = import ./vscodium.nix { inherit runTest; };
   vsftpd = runTest ./vsftpd.nix;
+  vz-vm-eval = pkgs.callPackage ./vz-vm-eval.nix { };
   waagent = runTest ./waagent.nix;
   wakapi = runTest ./wakapi.nix;
   wanderer = runTest ./wanderer.nix;
diff --git a/nixos/tests/erofs-store-image.nix b/nixos/tests/erofs-store-image.nix
new file mode 100644
index 000000000000..af2646c82277
--- /dev/null
+++ b/nixos/tests/erofs-store-image.nix
@@ -0,0 +1,354 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  algorithms = [
+    "lz4"
+    "lz4hc"
+    "lzma"
+    "deflate"
+    "libdeflate"
+    "zstd"
+  ];
+
+  evaluate =
+    definitions:
+    let
+      inherit
+        (lib.evalModules {
+          modules = [
+            ../modules/misc/assertions.nix
+            ../modules/virtualisation/nix-store-image.nix
+          ]
+          ++ map (value: { virtualisation.nixStoreImageCompression = value; }) definitions;
+        })
+        config
+        ;
+    in
+    lib.asserts.checkAssertWarn config.assertions [ ] config.virtualisation.nixStoreImageCompression;
+
+  defaults = [
+    { lz4 = { }; }
+    { lz4hc.level = null; }
+    {
+      lzma = {
+        level = null;
+        dictionarySize = null;
+        lc = null;
+        lp = null;
+        pb = null;
+      };
+    }
+    {
+      deflate = {
+        level = null;
+        dictionarySize = null;
+      };
+    }
+    { libdeflate.level = null; }
+    {
+      zstd = {
+        level = null;
+        dictionarySize = null;
+      };
+    }
+  ];
+
+  valid = {
+    lz4hc-minimum-level.lz4hc.level = 0;
+    lz4hc-maximum-level.lz4hc.level = 12;
+    lzma-minimum-level.lzma.level = 0;
+    lzma-maximum-level.lzma.level = 9;
+    lzma-minimum-extreme-level.lzma.level = 100;
+    lzma-maximum-extreme-level.lzma.level = 109;
+    lzma-minimum-dictionary.lzma.dictionarySize = 4096;
+    lzma-maximum-dictionary.lzma.dictionarySize = 8388608;
+    lzma-default-context-bits.lzma.lp = 1;
+    lzma-maximum-bits.lzma = {
+      lc = 0;
+      lp = 4;
+      pb = 4;
+    };
+    deflate-minimum-level.deflate.level = 1;
+    deflate-maximum-level.deflate.level = 9;
+    deflate-minimum-dictionary.deflate.dictionarySize = 1;
+    deflate-maximum-dictionary.deflate.dictionarySize = 32768;
+    libdeflate-minimum-level.libdeflate.level = 0;
+    libdeflate-maximum-level.libdeflate.level = 12;
+    zstd-minimum-level.zstd.level = 0;
+    zstd-maximum-level.zstd.level = 22;
+    zstd-minimum-dictionary.zstd.dictionarySize = 1024;
+    zstd-maximum-dictionary.zstd.dictionarySize = 1048576;
+  };
+
+  invalid = {
+    unknown-algorithm = "gzip";
+    arguments-in-shorthand = "zstd,level=6";
+    empty-union = { };
+    multiple-algorithms = {
+      lz4 = { };
+      zstd = { };
+    };
+    lz4-level.lz4.level = 1;
+    lz4hc-dictionary.lz4hc.dictionarySize = 4096;
+    negative-level.lz4hc.level = -1;
+    lz4hc-level.lz4hc.level = 13;
+    lzma-normal-level.lzma.level = 10;
+    lzma-extreme-level-too-small.lzma.level = 99;
+    lzma-extreme-level-too-large.lzma.level = 110;
+    lzma-dictionary-too-small.lzma.dictionarySize = 4095;
+    lzma-dictionary-too-large.lzma.dictionarySize = 8388609;
+    lzma-context-bits.lzma.lc = 5;
+    lzma-default-context-and-position-bits.lzma.lp = 2;
+    lzma-position-bits.lzma.pb = -1;
+    lzma-context-and-position-bits.lzma = {
+      lc = 3;
+      lp = 2;
+    };
+    deflate-zero-level.deflate.level = 0;
+    deflate-level.deflate.level = 10;
+    deflate-dictionary-not-power-of-two.deflate.dictionarySize = 8191;
+    deflate-dictionary-too-small.deflate.dictionarySize = 0;
+    deflate-dictionary-too-large.deflate.dictionarySize = 32769;
+    libdeflate-level.libdeflate.level = 13;
+    libdeflate-dictionary.libdeflate.dictionarySize = 4096;
+    zstd-level.zstd.level = 23;
+    string-level.zstd.level = "6";
+    zstd-dictionary-too-small.zstd.dictionarySize = 512;
+    zstd-dictionary-not-power-of-two.zstd.dictionarySize = 65535;
+    zstd-dictionary-too-large.zstd.dictionarySize = 2097152;
+    zstd-context-bits.zstd.lc = 2;
+  };
+
+  failures = lib.runTests (
+    {
+      test-default = {
+        expr = evaluate [ ];
+        expected = null;
+      };
+      test-shorthand = {
+        expr = map (algorithm: evaluate [ algorithm ]) algorithms;
+        expected = defaults;
+      };
+      test-explicit-defaults = {
+        expr = map (algorithm: evaluate [ { ${algorithm} = { }; } ]) algorithms;
+        expected = defaults;
+      };
+      test-merge = {
+        expr = evaluate [
+          "zstd"
+          { zstd.level = 6; }
+        ];
+        expected.zstd = {
+          level = 6;
+          dictionarySize = null;
+        };
+      };
+      test-conflicting-algorithms = {
+        expr =
+          (builtins.tryEval (
+            builtins.deepSeq (evaluate [
+              "lz4"
+              "zstd"
+            ]) true
+          )).success;
+        expected = false;
+      };
+    }
+    // lib.mapAttrs' (
+      name: value:
+      lib.nameValuePair "test-valid-${name}" {
+        expr = (builtins.tryEval (builtins.deepSeq (evaluate [ value ]) true)).success;
+        expected = true;
+      }
+    ) valid
+    // lib.mapAttrs' (
+      name: value:
+      lib.nameValuePair "test-invalid-${name}" {
+        expr = (builtins.tryEval (builtins.deepSeq (evaluate [ value ]) true)).success;
+        expected = false;
+      }
+    ) invalid
+  );
+
+  fixture = pkgs.runCommand "erofs-store-image-fixture" { } ''
+    mkdir "$out"
+    for ((i = 0; i < 8192; i++)); do
+      printf '%s\n' 'EROFS store image compression fixture'
+    done > "$out/payload"
+  '';
+  storePaths = pkgs.writeText "erofs-store-paths" "${fixture}\n";
+
+  supportedKernelConfigs =
+    lib.mapAttrs (algorithm: setting: pkgs.writeText "${algorithm}-kernel-config" "${setting}=y\n")
+      {
+        lz4 = "CONFIG_EROFS_FS_ZIP";
+        lz4hc = "CONFIG_EROFS_FS_ZIP";
+        lzma = "CONFIG_EROFS_FS_ZIP_LZMA";
+        deflate = "CONFIG_EROFS_FS_ZIP_DEFLATE";
+        libdeflate = "CONFIG_EROFS_FS_ZIP_DEFLATE";
+        zstd = "CONFIG_EROFS_FS_ZIP_ZSTD";
+      };
+  unsupportedKernelConfigs = {
+    missing = pkgs.writeText "erofs-missing-kernel-config" "";
+    disabled = pkgs.writeText "erofs-disabled-kernel-config" ''
+      # CONFIG_EROFS_FS_ZIP is not set
+      # CONFIG_EROFS_FS_ZIP_LZMA is not set
+      # CONFIG_EROFS_FS_ZIP_DEFLATE is not set
+      # CONFIG_EROFS_FS_ZIP_ZSTD is not set
+    '';
+  };
+
+  kernelChecks = lib.concatMapStringsSep "\n" (
+    algorithm:
+    lib.concatStringsSep "\n" (
+      lib.mapAttrsToList (name: kernelConfig: ''
+        if (
+          ${import ../lib/erofs-store-image.nix {
+            hostPkgs = pkgs;
+            inherit storePaths kernelConfig;
+            compression = evaluate [ algorithm ];
+            label = "nix-store";
+            destination = "unsupported-${algorithm}-${name}.erofs";
+          }}
+          :
+        ) 2> kernel-error; then
+          echo '${algorithm}: ${name} kernel decoder was accepted' >&2
+          exit 1
+        fi
+        grep -Fq 'virtualisation.nixStoreImageCompression: ${algorithm} requires CONFIG_EROFS_FS_ZIP' kernel-error
+        test ! -e unsupported-${algorithm}-${name}.erofs
+      '') unsupportedKernelConfigs
+    )
+  ) algorithms;
+
+  imageCases = [
+    {
+      name = "uncompressed";
+      value = null;
+      argument = null;
+      kernelConfig = unsupportedKernelConfigs.missing;
+    }
+  ]
+  ++ map (algorithm: {
+    name = algorithm;
+    value = algorithm;
+    argument = algorithm;
+  }) algorithms
+  ++ [
+    {
+      name = "lz4-without-kernel-config";
+      value = "lz4";
+      argument = "lz4";
+      kernelConfig = null;
+    }
+    {
+      name = "lz4hc-options";
+      value.lz4hc.level = 12;
+      argument = "lz4hc,level=12";
+    }
+    {
+      name = "lzma-options";
+      value.lzma = {
+        level = 106;
+        dictionarySize = 65536;
+        lc = 2;
+        lp = 1;
+        pb = 1;
+      };
+      argument = "lzma,dictsize=65536,lc=2,level=106,lp=1,pb=1";
+    }
+    {
+      name = "deflate-options";
+      value.deflate = {
+        level = 6;
+        dictionarySize = 8192;
+      };
+      argument = "deflate,dictsize=8192,level=6";
+    }
+    {
+      name = "libdeflate-options";
+      value.libdeflate.level = 12;
+      argument = "libdeflate,level=12";
+    }
+    {
+      name = "zstd-options";
+      value.zstd = {
+        level = 6;
+        dictionarySize = 65536;
+      };
+      argument = "zstd,dictsize=65536,level=6";
+    }
+  ];
+
+  mkfs = pkgs.writeShellScriptBin "mkfs.erofs" ''
+    printf '%s\n' "$@" > arguments
+    exec ${lib.getExe' pkgs.erofs-utils "mkfs.erofs"} "$@"
+  '';
+in
+assert
+  lib.debug.throwTestFailures {
+    inherit failures;
+    description = "EROFS store image options";
+  } == null;
+pkgs.runCommand "erofs-store-image" { nativeBuildInputs = [ pkgs.erofs-utils ]; } (
+  lib.concatMapStringsSep "\n" (
+    {
+      name,
+      value,
+      argument,
+      kernelConfig ? supportedKernelConfigs.${lib.head (lib.attrNames (evaluate [ value ]))},
+    }:
+    let
+      image = "${name}.erofs";
+      expectedArguments = pkgs.writeText "${name}-arguments" (
+        lib.concatStringsSep "\n" (
+          [ "--quiet" ]
+          ++ lib.optionals (argument != null) [
+            "-z"
+            argument
+          ]
+          ++ [
+            "--force-uid=0"
+            "--force-gid=0"
+            "-L"
+            "nix-store"
+            "-U"
+            "eb176051-bd15-49b7-9e6b-462e0b467019"
+            "-T"
+            "0"
+            "--hard-dereference"
+            "--tar=f"
+            image
+          ]
+        )
+        + "\n"
+      );
+    in
+    ''
+      ${import ../lib/erofs-store-image.nix {
+        hostPkgs = pkgs // {
+          erofs-utils = mkfs;
+        };
+        inherit storePaths;
+        label = "nix-store";
+        destination = image;
+        compression = evaluate [ value ];
+        inherit kernelConfig;
+      }}
+      diff -u ${expectedArguments} arguments
+      fsck.erofs --extract=extracted-${name} ${image}
+      diff -r ${fixture} extracted-${name}/${baseNameOf fixture}
+      ${lib.optionalString (value != null) ''
+        test "$(wc -c < ${image})" -lt "$(wc -c < uncompressed.erofs)"
+      ''}
+    ''
+  ) imageCases
+  + kernelChecks
+  + ''
+    touch "$out"
+  ''
+)
diff --git a/nixos/tests/qemu-vm-store-compression.nix b/nixos/tests/qemu-vm-store-compression.nix
new file mode 100644
index 000000000000..61ccfdc97773
--- /dev/null
+++ b/nixos/tests/qemu-vm-store-compression.nix
@@ -0,0 +1,91 @@
+{ lib, ... }:
+
+{
+  name = "qemu-vm-store-compression";
+
+  defaults = { pkgs, ... }: {
+    nix.enable = true;
+    environment = {
+      systemPackages = [ pkgs.erofs-utils ];
+      etc."erofs-compression-payload".text = lib.concatStrings (
+        lib.replicate 8192 "EROFS store image compression fixture\n"
+      );
+    };
+    virtualisation = {
+      useNixStoreImage = true;
+      memorySize = 512;
+    };
+  };
+
+  nodes =
+    lib.genAttrs
+      [
+        "lz4"
+        "lz4hc"
+        "lzma"
+        "deflate"
+        "libdeflate"
+      ]
+      (algorithm: {
+        boot.kernelPatches = lib.optionals (algorithm == "lzma") [
+          {
+            name = "erofs-lzma";
+            patch = null;
+            structuredExtraConfig.EROFS_FS_ZIP_LZMA = lib.kernel.yes;
+          }
+        ];
+        virtualisation = {
+          nixStoreImageCompression = algorithm;
+          writableStore = false;
+        };
+      })
+    // {
+      zstd.virtualisation = {
+        writableStore = true;
+        nixStoreImageCompression.zstd = {
+          level = 6;
+          dictionarySize = 65536;
+        };
+      };
+    };
+
+  testScript = ''
+    import re
+
+    build_derivation = """
+      nix-build --option substitute false -E 'derivation {
+        name = "compression-test";
+        builder = "/bin/sh";
+        args = ["-c" "echo something > $out"];
+        system = builtins.currentSystem;
+        preferLocalBuild = true;
+      }'
+    """
+
+    for machine in (lz4, lz4hc, lzma, deflate, libdeflate, zstd):
+        with subtest(f"{machine.name}: compressed store is readable"):
+            machine.start()
+            machine.wait_for_unit("multi-user.target")
+            machine.succeed("findmnt --kernel --type erofs /nix/.ro-store")
+            machine.succeed("test -x /run/current-system/sw/bin/bash")
+
+        with subtest(f"{machine.name}: store payload is compressed"):
+            path = machine.succeed("readlink -f /etc/erofs-compression-payload").strip()
+            inode = machine.succeed(
+                f"dump.erofs --path={path.removeprefix('/nix/store')} /dev/disk/by-label/nix-store"
+            )
+            sizes = re.search(r"^Size: (\d+)\s+On-disk size: (\d+)", inode, re.MULTILINE)
+            assert sizes is not None, inode
+            logical_size, on_disk_size = map(int, sizes.groups())
+            assert on_disk_size < logical_size, inode
+
+        if machine is zstd:
+            with subtest("Writable overlay on a compressed store"):
+                machine.succeed(build_derivation)
+        else:
+            with subtest(f"{machine.name}: read-only compressed store"):
+                machine.fail(build_derivation)
+
+        machine.shutdown()
+  '';
+}
diff --git a/nixos/tests/vz-vm-eval.nix b/nixos/tests/vz-vm-eval.nix
new file mode 100644
index 000000000000..7c3bec8e6277
--- /dev/null
+++ b/nixos/tests/vz-vm-eval.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  hostPkgs = import pkgs.path { system = "aarch64-darwin"; };
+  guestPkgs = import pkgs.path { system = "aarch64-linux"; };
+
+  runner =
+    compression: closure:
+    (guestPkgs.nixos {
+      imports = [ ../modules/virtualisation/vz-vm.nix ];
+      system.stateVersion = lib.trivial.release;
+      virtualisation.nixStoreImageCompression = compression;
+      virtualisation.host.pkgs = hostPkgs // {
+        closureInfo = _: closure;
+        writeShellScript = _: script: script;
+        writeText = _: _: "/config";
+        runCommand = _: _: script: { inherit script; };
+      };
+    }).config.system.build.vm.script;
+
+  closure = "/nix/store/00000000000000000000000000000000-closure-info";
+  imageName =
+    compression: storeClosure:
+    lib.head (
+      builtins.match ".*storeImage=\"\\$imageDir/([^\"]+)\".*" (runner compression storeClosure)
+    );
+
+  cachedImage = compression: imageName compression closure;
+
+  defaults = cachedImage "zstd";
+  guestSystem =
+    compression:
+    (guestPkgs.nixos {
+      imports = [ ../modules/virtualisation/vz-vm.nix ];
+      system.stateVersion = lib.trivial.release;
+      virtualisation.nixStoreImageCompression = compression;
+      virtualisation.host.pkgs = hostPkgs;
+    }).config.system.build.toplevel.drvPath;
+
+  level = cachedImage { zstd.level = 6; };
+  dictionary = cachedImage {
+    zstd = {
+      level = 6;
+      dictionarySize = 65536;
+    };
+  };
+
+  failures = lib.runTests {
+    test-uncompressed-cache-name = {
+      expr = map (imageName null) [
+        closure
+        "/nix/store/11111111111111111111111111111111-closure-info"
+      ];
+      expected = [
+        "store-00000000000000000000000000000000.img"
+        "store-11111111111111111111111111111111.img"
+      ];
+    };
+    test-compression-preserves-guest = {
+      expr = map guestSystem [
+        "lz4"
+        "lzma"
+        { zstd.level = 6; }
+      ];
+      expected = lib.replicate 3 (guestSystem null);
+    };
+    test-compression-cache-key = {
+      expr = {
+        shorthand = defaults == cachedImage { zstd = { }; };
+        disabled = defaults != cachedImage null;
+        algorithm = defaults != cachedImage "lz4";
+        level = defaults != level;
+        dictionary = level != dictionary;
+      };
+      expected = {
+        shorthand = true;
+        disabled = true;
+        algorithm = true;
+        level = true;
+        dictionary = true;
+      };
+    };
+    test-closure-cache-key = {
+      expr =
+        imageName "zstd" closure
+        == imageName "zstd" "/nix/store/11111111111111111111111111111111-closure-info";
+      expected = false;
+    };
+    test-compression-arguments = {
+      expr = lib.hasInfix "-z 'zstd,dictsize=65536,level=6'" (
+        runner {
+          zstd = {
+            level = 6;
+            dictionarySize = 65536;
+          };
+        } closure
+      );
+      expected = true;
+    };
+  };
+in
+assert
+  lib.debug.throwTestFailures {
+    inherit failures;
+    description = "VZ store image evaluation";
+  } == null;
+pkgs.emptyFile
