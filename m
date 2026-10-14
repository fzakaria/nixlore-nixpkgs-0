From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pkgConfigCheckHook: add tests
Date: Wed, 14 Oct 2026 06:57:09 +0000
Message-ID: <573917.patch.c57e0f5d2e1b@nixpkgs.nixlore.dev>
In-Reply-To: <573917@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917/commits/c57e0f5d2e1b972fc1f38b6778a3fa682476cf91
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test a cheap to build real consumer too: lunasvg.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../by-name/pk/pkgConfigCheckHook/package.nix | 14 +++++
 .../tests/check-module-dev-output.nix         | 45 ++++++++++++++++
 .../pkgConfigCheckHook/tests/check-module.nix | 40 +++++++++++++++
 .../check-modules-no-structured-attrs.nix     | 51 +++++++++++++++++++
 .../tests/check-modules.nix                   | 51 +++++++++++++++++++
 .../tests/dont-check-version.nix              | 42 +++++++++++++++
 .../tests/fail-empty-modules.nix              | 41 +++++++++++++++
 .../tests/fail-missing-module.nix             | 42 +++++++++++++++
 .../tests/fail-version-mismatch.nix           | 47 +++++++++++++++++
 9 files changed, 373 insertions(+)
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/tests/check-module-dev-output.nix
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/tests/check-module.nix
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/tests/check-modules-no-structured-attrs.nix
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/tests/check-modules.nix
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/tests/dont-check-version.nix
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-empty-modules.nix
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-missing-module.nix
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-version-mismatch.nix

diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
index fd89df96c271..f021a4978ed4 100644
--- a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  callPackage,
   makeSetupHook,
   buildPackages,
+  lunasvg,
 }:
 
 makeSetupHook {
@@ -12,4 +14,16 @@ makeSetupHook {
   substitutions = {
     pkgconfig = lib.getExe buildPackages.pkg-config;
   };
+
+  passthru = {
+    tests =
+      lib.packagesFromDirectoryRecursive {
+        inherit callPackage;
+        directory = ./tests;
+      }
+      // {
+        # few consumers that are good to test
+        inherit lunasvg;
+      };
+  };
 } ./pkgConfigCheckHook.sh
diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-module-dev-output.nix b/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-module-dev-output.nix
new file mode 100644
index 000000000000..10e4bf8a76a9
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-module-dev-output.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  pkgConfigCheckHook,
+}:
+
+stdenvNoCC.mkDerivation {
+  # explicit pname and version are required for the hook to work but
+  # name is manually set to keep drvPath consistent across
+  # tests for pkgConfigCheckHook
+  pname = "test";
+  version = "1.0.0";
+  name = "pkg-config-check-hook--check-module-dev-output";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # src is required to be passed to mkDerivation
+  src = null;
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out $dev/lib/pkgconfig
+    cat > $dev/lib/pkgconfig/test.pc <<EOF
+    Name: test
+    Description: test module
+    Version: $version
+    EOF
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "test" ];
+  doInstallCheck = true;
+
+  meta.platforms = lib.platforms.all;
+}
diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-module.nix b/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-module.nix
new file mode 100644
index 000000000000..32dac56839e5
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-module.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  pkgConfigCheckHook,
+}:
+
+stdenvNoCC.mkDerivation {
+  # explicit pname and version are required for the hook to work but
+  # name is manually set to keep drvPath consistent across
+  # tests for pkgConfigCheckHook
+  pname = "test";
+  version = "1.0.0";
+  name = "pkg-config-check-hook--check-module";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # src is required to be passed to mkDerivation
+  src = null;
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/pkgconfig
+    cat > $out/lib/pkgconfig/test.pc <<EOF
+    Name: test
+    Description: test module
+    Version: $version
+    EOF
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "test" ];
+  doInstallCheck = true;
+
+  meta.platforms = lib.platforms.all;
+}
diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-modules-no-structured-attrs.nix b/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-modules-no-structured-attrs.nix
new file mode 100644
index 000000000000..972e8d10a653
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-modules-no-structured-attrs.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  pkgConfigCheckHook,
+}:
+
+stdenvNoCC.mkDerivation {
+  # explicit pname and version are required for the hook to work but
+  # name is manually set to keep drvPath consistent across
+  # tests for pkgConfigCheckHook
+  pname = "test";
+  version = "1.0.0";
+  name = "pkg-config-check-hook--check-modules-no-structured-attrs";
+
+  strictDeps = true;
+  __structuredAttrs = false;
+
+  # src is required to be passed to mkDerivation
+  src = null;
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/pkgconfig $out/share/pkgconfig
+    for module in xyz abc; do
+      cat > $out/lib/pkgconfig/$module.pc <<EOF
+    Name: $module
+    Description: test module $module
+    Version: $version
+    EOF
+    done
+    cat > $out/share/pkgconfig/nix.pc <<EOF
+    Name: nix
+    Description: test module nix
+    Version: $version
+    EOF
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [
+    "xyz"
+    "abc"
+    "nix"
+  ];
+  doInstallCheck = true;
+
+  meta.platforms = lib.platforms.all;
+}
diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-modules.nix b/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-modules.nix
new file mode 100644
index 000000000000..5aef77528302
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-modules.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  pkgConfigCheckHook,
+}:
+
+stdenvNoCC.mkDerivation {
+  # explicit pname and version are required for the hook to work but
+  # name is manually set to keep drvPath consistent across
+  # tests for pkgConfigCheckHook
+  pname = "test";
+  version = "1.0.0";
+  name = "pkg-config-check-hook--check-modules";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # src is required to be passed to mkDerivation
+  src = null;
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/pkgconfig $out/share/pkgconfig
+    for module in xyz abc; do
+      cat > $out/lib/pkgconfig/$module.pc <<EOF
+    Name: $module
+    Description: test module $module
+    Version: $version
+    EOF
+    done
+    cat > $out/share/pkgconfig/nix.pc <<EOF
+    Name: nix
+    Description: test module nix
+    Version: $version
+    EOF
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [
+    "xyz"
+    "abc"
+    "nix"
+  ];
+  doInstallCheck = true;
+
+  meta.platforms = lib.platforms.all;
+}
diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/tests/dont-check-version.nix b/pkgs/by-name/pk/pkgConfigCheckHook/tests/dont-check-version.nix
new file mode 100644
index 000000000000..b0cb3b590cfe
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/tests/dont-check-version.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  pkgConfigCheckHook,
+}:
+
+stdenvNoCC.mkDerivation {
+  # explicit pname and version are required for the hook to work but
+  # name is manually set to keep drvPath consistent across
+  # tests for pkgConfigCheckHook
+  pname = "test";
+  version = "1.0.0";
+  name = "pkg-config-check-hook--dont-check-version";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # src is required to be passed to mkDerivation
+  src = null;
+  dontUnpack = true;
+
+  # module version intentionally differs from $version
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/pkgconfig
+    cat > $out/lib/pkgconfig/test.pc <<EOF
+    Name: test
+    Description: test module
+    Version: 1.0
+    EOF
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "test" ];
+  dontPkgConfigCheckVersion = true;
+  doInstallCheck = true;
+
+  meta.platforms = lib.platforms.all;
+}
diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-empty-modules.nix b/pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-empty-modules.nix
new file mode 100644
index 000000000000..78891112562c
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-empty-modules.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  testers,
+  pkgConfigCheckHook,
+}:
+
+testers.testBuildFailure' {
+  drv = stdenvNoCC.mkDerivation {
+    # explicit pname and version are required for the hook to work but
+    # name is manually set to keep drvPath consistent across
+    # tests for pkgConfigCheckHook
+    pname = "test";
+    version = "1.0.0";
+    name = "pkg-config-check-hook--fail-empty-modules";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    # src is required to be passed to mkDerivation
+    src = null;
+    dontUnpack = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      touch $out
+
+      runHook postInstall
+    '';
+
+    # pkgConfigModules is intentionally not set
+    nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+    doInstallCheck = true;
+
+    meta.platforms = lib.platforms.all;
+  };
+  expectedBuilderLogEntries = [
+    "pkgConfigCheckHook: pkgConfigModules is empty or unset"
+  ];
+}
diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-missing-module.nix b/pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-missing-module.nix
new file mode 100644
index 000000000000..d2d1e1f5c91a
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-missing-module.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  testers,
+  pkgConfigCheckHook,
+}:
+
+testers.testBuildFailure' {
+  drv = stdenvNoCC.mkDerivation {
+    # explicit pname and version are required for the hook to work but
+    # name is manually set to keep drvPath consistent across
+    # tests for pkgConfigCheckHook
+    pname = "test";
+    version = "1.0.0";
+    name = "pkg-config-check-hook--fail-missing-module";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    # src is required to be passed to mkDerivation
+    src = null;
+    dontUnpack = true;
+
+    # no .pc file is installed
+    installPhase = ''
+      runHook preInstall
+
+      touch $out
+
+      runHook postInstall
+    '';
+
+    nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+    pkgConfigModules = [ "test" ];
+    doInstallCheck = true;
+
+    meta.platforms = lib.platforms.all;
+  };
+  expectedBuilderLogEntries = [
+    "pkg-config module test not found"
+  ];
+}
diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-version-mismatch.nix b/pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-version-mismatch.nix
new file mode 100644
index 000000000000..41a2b0a3cd3d
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/tests/fail-version-mismatch.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  testers,
+  pkgConfigCheckHook,
+}:
+
+testers.testBuildFailure' {
+  drv = stdenvNoCC.mkDerivation {
+    # explicit pname and version are required for the hook to work but
+    # name is manually set to keep drvPath consistent across
+    # tests for pkgConfigCheckHook
+    pname = "test";
+    version = "1.0.0";
+    name = "pkg-config-check-hook--fail-version-mismatch";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    # src is required to be passed to mkDerivation
+    src = null;
+    dontUnpack = true;
+
+    # module version intentionally differs from $version
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/lib/pkgconfig
+      cat > $out/lib/pkgconfig/test.pc <<EOF
+      Name: test
+      Description: test module
+      Version: 1.0
+      EOF
+
+      runHook postInstall
+    '';
+
+    nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+    pkgConfigModules = [ "test" ];
+    doInstallCheck = true;
+
+    meta.platforms = lib.platforms.all;
+  };
+  expectedBuilderLogEntries = [
+    "pkg-config module test has version 1.0, expected 1.0.0"
+  ];
+}
