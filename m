From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vm-test: init; testers.runImageTest: init
Date: Mon, 16 Nov 2026 22:13:41 +0000
Message-ID: <589203.patch.bd793922a8b0@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203/commits/bd793922a8b0ba4b20752f8940b8ae53e35a4dd3
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix        |  17 +
 pkgs/build-support/testers/test/default.nix   |   2 +
 .../testers/test/image-test/hello.txt         |   1 +
 .../build-support/testers/vm-test/default.nix | 314 ++++++++++++++++++
 .../testers/vm-test/machine-options.nix       | 129 +++++++
 pkgs/build-support/testers/vm-test/run.nix    |  24 ++
 .../testers/vm-test/test-script-prepend.py    |  13 +
 7 files changed, 500 insertions(+)
 create mode 100644 pkgs/build-support/testers/test/image-test/hello.txt
 create mode 100644 pkgs/build-support/testers/vm-test/default.nix
 create mode 100644 pkgs/build-support/testers/vm-test/machine-options.nix
 create mode 100644 pkgs/build-support/testers/vm-test/run.nix
 create mode 100644 pkgs/build-support/testers/vm-test/test-script-prepend.py

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 5d9f568d2ed3..85a4cae1455f 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -209,6 +209,23 @@
       node.pkgs = pkgsLinux;
     };
 
+  # See https://nixos.org/manual/nixpkgs/unstable/#tester-runImageTest
+  # or doc/build-helpers/testers.chapter.md
+  runImageTest =
+    let
+      vmTest = import ./vm-test/run.nix {
+        inherit lib;
+        hostPkgs = pkgs;
+      };
+    in
+    testModule:
+    vmTest.runTest {
+      _file = "pkgs.runImageTest implementation";
+      imports = [
+        (lib.setDefaultModuleLocation "the argument that was passed to pkgs.runImageTest" testModule)
+      ];
+    };
+
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-invalidateFetcherByDrvHash
   # or doc/build-helpers/testers.chapter.md
   nixosTest =
diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index 739f415d7670..55a8ddfb20ea 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -86,6 +86,8 @@ lib.recurseIntoAttrs {
 
   inherit runNixOSTest-example;
 
+  runImageTest-arch = pkgs.callPackage ./image-test/arch.nix { };
+
   runNixOSTest-extendNixOS =
     let
       t = runNixOSTest-example.extendNixOS {
diff --git a/pkgs/build-support/testers/test/image-test/hello.txt b/pkgs/build-support/testers/test/image-test/hello.txt
new file mode 100644
index 000000000000..0a3c544378ef
--- /dev/null
+++ b/pkgs/build-support/testers/test/image-test/hello.txt
@@ -0,0 +1 @@
+hello from the host
diff --git a/pkgs/build-support/testers/vm-test/default.nix b/pkgs/build-support/testers/vm-test/default.nix
new file mode 100644
index 000000000000..80a2b512e4ef
--- /dev/null
+++ b/pkgs/build-support/testers/vm-test/default.nix
@@ -0,0 +1,314 @@
+{
+  config,
+  lib,
+  hostPkgs,
+  ...
+}:
+let
+  inherit (lib)
+    mkOption
+    types
+    literalExpression
+    literalMD
+    ;
+
+  inherit (hostPkgs.stdenv.hostPlatform) isLinux isx86_64;
+
+  machines = config.machines;
+in
+{
+  options = {
+    name = mkOption {
+      description = "The name of the test, used in derivation names.";
+      type = types.str;
+    };
+
+    machines = mkOption {
+      description = ''
+        The virtual machines to boot, keyed by the name a test script uses to
+        refer to them.
+
+        A test with exactly one machine can also refer to it as `machine`.
+      '';
+      type = types.lazyAttrsOf (
+        types.submodule (
+          { name, ... }:
+          {
+            _file = "pkgs/build-support/testers/vm-test/machine-options.nix";
+            imports = [ ./machine-options.nix ];
+            config.name = name;
+          }
+        )
+      );
+      default = { };
+      example = literalExpression ''
+        {
+          server.image = pkgs.arch-cloud-image;
+        }
+      '';
+    };
+
+    testScript = mkOption {
+      description = ''
+        A Python coroutine body that drives the machines.
+
+        The top level is async using `asyncio`.
+
+        ```python
+        await machine.wait_for_unit("sshd.service")
+        out = await machine.succeed("cat /etc/os-release")
+        ```
+
+        See the `Machine` object documentation in the `image-test-driver`
+        package for the full API.
+      '';
+      type = types.lines;
+    };
+
+    testScriptString = mkOption {
+      description = "The resolved test script.";
+      internal = true;
+      readOnly = true;
+      default =
+        if config.testScriptFile != null then
+          builtins.readFile config.testScriptFile
+        else
+          config.testScript;
+      defaultText = literalMD "`testScriptFile` if set, otherwise `testScript`.";
+      type = types.lines;
+    };
+
+    testScriptFile = mkOption {
+      description = ''
+        Like [`testScript`](#test-opt-testScript), but read from a file.
+      '';
+      type = types.nullOr types.path;
+      default = null;
+    };
+
+    globalTimeout = mkOption {
+      description = ''
+        A deadline for the whole test, in seconds.
+      '';
+      type = types.ints.positive;
+      default = 1800;
+      example = 600;
+    };
+
+    driver = mkOption {
+      description = "The driver package that runs the test.";
+      type = types.package;
+      default = hostPkgs.image-test-driver;
+      defaultText = literalExpression "hostPkgs.image-test-driver";
+    };
+
+    driverConfiguration = mkOption {
+      description = "The configuration handed to the driver.";
+      internal = true;
+      type = types.raw;
+    };
+
+    driverConfigurationFile = mkOption {
+      description = "The driver configuration, serialized.";
+      internal = true;
+      type = types.path;
+    };
+
+    rawTestDerivation = mkOption {
+      description = ''
+        The test before `meta` and `passthru` are attached.
+
+        Not intended for general use; use [`test`](#test-opt-test) instead.
+      '';
+      internal = true;
+      type = types.package;
+    };
+
+    test = mkOption {
+      description = "The derivation that runs the test.";
+      type = types.package;
+    };
+
+    meta = mkOption {
+      description = ''
+        `meta` attributes for the returned derivation.
+      '';
+      type = types.submodule {
+        options = {
+          maintainers = mkOption {
+            type = types.listOf types.raw;
+            default = [ ];
+            description = "The maintainers of this test.";
+          };
+          teams = mkOption {
+            type = types.listOf types.raw;
+            default = [ ];
+            description = "The maintainer teams of this test.";
+          };
+          timeout = mkOption {
+            description = "";
+            type = types.ints.positive;
+            default = 1800;
+          };
+          broken = mkOption {
+            type = types.bool;
+            default = false;
+          };
+          platforms = mkOption {
+            description = ''
+              Platforms the test can run on.
+            '';
+            type = types.listOf types.raw;
+            default = lib.platforms.linux;
+          };
+          hydraPlatforms = mkOption {
+            description = ''
+              Platforms Hydra should build this test on.
+
+              Defaults to nothing for now.
+            '';
+            type = types.listOf types.raw;
+            default = [ ];
+          };
+        };
+      };
+      default = { };
+    };
+
+    skipLint = mkOption {
+      description = ''
+        Do not lint the test script.
+
+        Do not commit a `skipLint` test, it's useful for development.
+      '';
+      type = types.bool;
+      default = false;
+    };
+
+    skipTypeCheck = mkOption {
+      description = ''
+        Do not type check the test script.
+
+        Do not commit a `skipTypeCheck` test, it's useful for development.
+      '';
+      type = types.bool;
+      default = false;
+    };
+
+    requiredFeatures = mkOption {
+      description = "Builder features this test needs.";
+      type = types.submodule {
+        options.kvm = mkOption {
+          type = types.bool;
+          default = isLinux && machines != { };
+          defaultText = literalMD "`true` when running on Linux with any machines defined.";
+          description = "Whether KVM is required.";
+        };
+      };
+      default = { };
+    };
+
+    passthru = mkOption {
+      description = "Extra attributes for consumers of the test derivation.";
+      type = types.lazyAttrsOf types.raw;
+      default = { };
+    };
+  };
+
+  imports = [
+    # `assertions` is generic to the module system, not specific to NixOS.
+    ../../../../lib/modules/generic/assertions.nix
+  ];
+
+  config = {
+    assertions = [
+      {
+        assertion = config.testScript != "" || config.testScriptFile != null;
+        message = "`testScript` or `testScriptFile` must be set.";
+      }
+      {
+        # test.thing hardcodes `-machine q35,accel=kvm` plus x86 OVMF.
+        assertion = !isLinux || isx86_64 || machines == { };
+        message = ''
+          Image tests currently only know how to boot an x86_64 guest.
+        '';
+      }
+    ];
+
+    driverConfiguration = {
+      machines = lib.mapAttrs (_: machine: machine.driverConfiguration) machines;
+      global_timeout = config.globalTimeout;
+      test_script = hostPkgs.writeText "test-script" config.testScriptString;
+    };
+
+    driverConfigurationFile = hostPkgs.writers.writeJSON "driver-configuration.json" config.driverConfiguration;
+
+    rawTestDerivation = hostPkgs.stdenvNoCC.mkDerivation {
+      name = "image-test-run-${config.name}";
+      requiredSystemFeatures = lib.attrNames (
+        lib.filterAttrs (_: enabled: enabled) config.requiredFeatures
+      );
+      meta = {
+        inherit (config.meta)
+          maintainers
+          teams
+          timeout
+          broken
+          ;
+        platforms = config.meta.platforms;
+        hydraPlatforms = config.meta.hydraPlatforms;
+      };
+      nativeBuildInputs =
+        config.driver.passthru.runtimeDependencies or [ ]
+        ++ lib.optionals (!config.skipLint) [ hostPkgs.ruff ]
+        ++ lib.optionals (!config.skipTypeCheck) [
+          hostPkgs.ty
+          hostPkgs.python3
+        ];
+
+      buildCommand = ''
+        mkdir -p $out
+
+        ${lib.optionalString (!config.skipTypeCheck || !config.skipLint) ''
+          python3 ${./prepare-typecheck.py} \
+            ${./test-script-prepend.py} \
+            ${config.driverConfiguration.test_script} \
+            test-script-with-types
+        ''}
+
+        ${lib.optionalString (!config.skipTypeCheck) ''
+          ty check \
+            --python "${hostPkgs.python3.interpreter}" \
+            --extra-search-path "${config.driver}/${hostPkgs.python3.sitePackages}" \
+            test-script-with-types
+        ''}
+
+        ${lib.optionalString (!config.skipLint) ''
+          echo "Linting the test script (disable with skipLint)"
+          ruff check --select F test-script-with-types
+        ''}
+
+        ${lib.getExe config.driver} \
+          --config ${config.driverConfigurationFile} \
+          --log-level info \
+          -o $out
+      '';
+    };
+
+    passthru = {
+      inherit (config) driverConfiguration;
+
+      driverInteractive = hostPkgs.writeShellScriptBin "image-test-interactive-${config.name}" ''
+        exec ${lib.getExe config.driver} \
+          --config ${config.driverConfigurationFile} \
+          --log-level info \
+          --interactive \
+          -o "$PWD"
+      '';
+    };
+
+    test = config.rawTestDerivation.overrideAttrs (previous: {
+      passthru = (previous.passthru or { }) // config.passthru;
+    });
+  };
+}
diff --git a/pkgs/build-support/testers/vm-test/machine-options.nix b/pkgs/build-support/testers/vm-test/machine-options.nix
new file mode 100644
index 000000000000..ebcb2db4eefa
--- /dev/null
+++ b/pkgs/build-support/testers/vm-test/machine-options.nix
@@ -0,0 +1,129 @@
+{
+  config,
+  lib,
+  ...
+}:
+let
+  inherit (lib) mkOption types literalExpression;
+in
+{
+  options = {
+    name = mkOption {
+      description = "The attribute name this machine was declared under.";
+      type = types.str;
+      readOnly = true;
+    };
+
+    image = mkOption {
+      description = ''
+        The disk image to boot.
+
+        A package or path whose output is a qcow2 image.
+      '';
+      type = types.either types.package types.path;
+      example = literalExpression "pkgs.arch-cloud-image";
+    };
+
+    cpus = mkOption {
+      description = "Number of virtual CPUs.";
+      type = types.ints.positive;
+      default = 2;
+    };
+
+    memory = mkOption {
+      description = "Guest memory, in the format qemu accepts (`2G`, `1024`).";
+      type = types.either types.ints.positive types.str;
+      default = "2G";
+    };
+
+    boot = mkOption {
+      description = "Whether to boot via EFI or the MBR.";
+      type = types.enum [
+        "efi"
+        "mbr"
+      ];
+      default = "efi";
+    };
+
+    snapshot = mkOption {
+      description = ''
+        Discard the guest's writes instead of storing them back into the image.
+
+        This is necessary for any image coming from the store as the file is
+        read-only.
+
+        Turn it off only for an image you wrote outside the store and intend to
+        mutate.
+      '';
+      type = types.bool;
+      default = true;
+    };
+
+    networking = mkOption {
+      description = ''
+        Whether to give the guest a network device.
+
+        Off by default: commands go over vsock, so most tests do not need a
+        network.
+      '';
+      type = types.bool;
+      default = false;
+    };
+
+    credentials = mkOption {
+      description = ''
+        systemd credentials to hand the guest through SMBIOS OEM strings.
+
+        The guest sees these in its DMI tables, which systemd turns into
+        `LoadCredential=`-style credentials.
+
+        See
+        https://www.freedesktop.org/software/systemd/man/latest/systemd.system-credentials.html
+        for standard examples.
+      '';
+      type = types.attrsOf types.str;
+      default = { };
+      example = literalExpression ''
+        { "myapp.config" = "key=value"; }
+      '';
+    };
+
+    cloudInit = mkOption {
+      description = ''
+        cloud-init user data as an escape hatch.
+
+        Credentials are the better mechanism. Use this only when you need
+        cloud-init itself to act (growing a partition, installing packages).
+      '';
+      type = types.nullOr (types.attrsOf types.raw);
+      default = null;
+    };
+
+    bootTimeout = mkOption {
+      description = "Seconds to wait for the guest to become reachable.";
+      type = types.ints.positive;
+      default = 120;
+    };
+
+    driverConfiguration = mkOption {
+      internal = true;
+      type = types.raw;
+    };
+  };
+
+  config.driverConfiguration = {
+    inherit (config) name;
+    backend = "qemu";
+    image = if builtins.isPath config.image then toString config.image else "${config.image}";
+    inherit (config)
+      cpus
+      boot
+      snapshot
+      networking
+      credentials
+      cloudInit
+      ;
+    memory = toString config.memory;
+    boot_timeout = config.bootTimeout;
+  };
+}
diff --git a/pkgs/build-support/testers/vm-test/run.nix b/pkgs/build-support/testers/vm-test/run.nix
new file mode 100644
index 000000000000..9ba405a091c0
--- /dev/null
+++ b/pkgs/build-support/testers/vm-test/run.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  hostPkgs,
+}:
+
+# Entry point for the image test framework, in the same spirit as
+# `nixos/lib/testing/default.nix`'s `runTest`.
+
+let
+  testModules = [ ./default.nix ];
+
+  evalTest =
+    module:
+    lib.evalModules {
+      modules = testModules ++ [ module ];
+      class = "vmTest";
+      specialArgs = { inherit hostPkgs; };
+    };
+in
+{
+  inherit evalTest;
+
+  runTest = module: (evalTest module).config.test;
+}
diff --git a/pkgs/build-support/testers/vm-test/test-script-prepend.py b/pkgs/build-support/testers/vm-test/test-script-prepend.py
new file mode 100644
index 000000000000..36616a02cbdc
--- /dev/null
+++ b/pkgs/build-support/testers/vm-test/test-script-prepend.py
@@ -0,0 +1,13 @@
+# Type information prepended to an image test script so that it can be type
+# checked and linted.
+#
+# This mirrors `nixos/lib/test-script-prepend.py` for the NixOS driver.
+
+from typing import Any, cast
+
+from image_test_driver.machine.base import BaseMachine
+from image_test_driver.machine.qemu import QemuMachine
+
+machine = cast(QemuMachine, None)
+machines = cast("list[BaseMachine]", [])
+driver = cast(Any, None)
