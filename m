From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/tests/kernel-module-verification: init
Date: Wed, 07 Oct 2026 05:17:23 +0000
Message-ID: <571181.patch.2906068119bc@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181/commits/2906068119bcfae34ca72db291ba5c3285cb91d5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |   5 +
 nixos/tests/kernel-module-verification.nix | 102 +++++++++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 nixos/tests/kernel-module-verification.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 205adae93797..d71dce83fe27 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -974,6 +974,11 @@ in
   };
   kernel-generic = handleTest ./kernel-generic { };
   kernel-latest-ath-user-regd = runTest ./kernel-latest-ath-user-regd.nix;
+  kernel-module-verification = runTest ./kernel-module-verification.nix;
+  kernel-module-verification-latest = runTest {
+    imports = [ ./kernel-module-verification.nix ];
+    _module.args.latestKernel = true;
+  };
   kernel-rust = handleTest ./kernel-rust.nix { };
   keter = runTest ./keter.nix;
   kexec = runTest ./kexec.nix;
diff --git a/nixos/tests/kernel-module-verification.nix b/nixos/tests/kernel-module-verification.nix
new file mode 100644
index 000000000000..d7c37e694cf7
--- /dev/null
+++ b/nixos/tests/kernel-module-verification.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  config,
+  latestKernel,
+  ...
+}:
+
+let
+  test-module =
+    {
+      stdenv,
+      kernel,
+      kernelModuleMakeFlags,
+    }:
+    stdenv.mkDerivation {
+      pname = "linux-test-module";
+      inherit (kernel) version src;
+
+      nativeBuildInputs = kernel.moduleBuildDependencies;
+
+      makeFlags = [
+        "-C"
+        "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+
+        "M=$(PWD)"
+        "INSTALL_MOD_PATH=${placeholder "out"}"
+        "DEPMOD=true"
+      ]
+      ++ kernelModuleMakeFlags;
+
+      installTargets = [ "modules_install" ];
+
+      preBuild = ''
+        cd -- "$(mktemp -d)"
+        cp "$NIX_BUILD_TOP/$sourceRoot/lib/test_module.c" .
+        printf 'obj-m = test_module.o\n' > Kbuild
+      '';
+
+      strictDeps = true;
+
+      __structuredAttrs = true;
+
+      meta = {
+        description = "Linux kernel test module";
+        inherit (kernel.meta)
+          license
+          homepage
+          platforms
+          badPlatforms
+          ;
+        teams = [ lib.teams.boot-security ];
+      };
+    };
+in
+
+{
+  _module.args.latestKernel = lib.mkDefault false;
+
+  name = "kernel-module-verification";
+
+  meta = {
+    teams = [ lib.teams.boot-security ];
+  };
+
+  nodes.machine =
+    {
+      pkgs,
+      config,
+      ...
+    }:
+    {
+      boot.kernelPackages = if latestKernel then pkgs.linuxPackages_latest else pkgs.linuxPackages;
+
+      boot.kernelParams = [ "module.sig_enforce=1" ];
+
+      boot.extraModulePackages = [
+        (config.boot.kernelPackages.callPackage test-module { })
+      ];
+      boot.kernelModules = [ "test_module" ];
+
+      system.systemBuilderCommands =
+        let
+          target =
+            if pkgs.stdenv.hostPlatform.isAarch64 then
+              "vmlinuz.efi"
+            else
+              config.boot.kernelPackages.kernel.target;
+          finalKernel = config.boot.kernelPackages.rebuildImage {
+            inherit target;
+            inherit (config.system) modulesTree;
+          };
+          kernelPath = "${finalKernel}/${target}";
+        in
+        lib.mkAfter ''
+          ln -sf -- ${lib.escapeShellArg kernelPath} $out/kernel
+        '';
+    };
+
+  testScript = ''
+    machine.succeed("journalctl --dmesg --grep='^test_module: Hello, world$'")
+  '';
+}
