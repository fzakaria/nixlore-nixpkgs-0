From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos-rebuild-ng: use callPackage from python3Packages
Date: Fri, 24 Oct 2025 22:23:47 +0000
Message-ID: <455383.patch.7154574955e5@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383/commits/7154574955e547c2b25ac97d9ac3a3c9bf687b86
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables removal of the `with` statements in the derivation.
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix  | 166 +++--------------
 pkgs/by-name/ni/nixos-rebuild-ng/python.nix   | 171 ++++++++++++++++++
 .../ni/nixos-rebuild-ng/tests/repl.nix        |   2 +-
 3 files changed, 193 insertions(+), 146 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/python.nix

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 33f52e0e1c68..8add24cc58cb 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -1,162 +1,38 @@
 {
-  lib,
   stdenv,
-  callPackage,
+  python3Packages,
+
+  # These are required to be passed through.
   installShellFiles,
+  lixPackageSets,
   mkShell,
   nix,
-  python3,
-  python3Packages,
-  runCommand,
+  nixVersions,
+  nixos-rebuild-ng,
+  nixosTests,
   scdoc,
+
   withNgSuffix ? true,
   withReexec ? false,
   withShellFiles ? true,
   # Very long tmp dirs lead to "too long for Unix domain socket"
   # SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
   withTmpdir ? if stdenv.hostPlatform.isDarwin then "/tmp" else null,
-  # passthru.tests
-  nixosTests,
-  nixVersions,
-  lixPackageSets,
-  nixos-rebuild-ng,
 }:
-let
-  executable = if withNgSuffix then "nixos-rebuild-ng" else "nixos-rebuild";
-in
-python3Packages.buildPythonApplication rec {
-  pname = "nixos-rebuild-ng";
-  version = lib.trivial.release;
-  src = ./src;
-  pyproject = true;
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
 
-  nativeBuildInputs = lib.optionals withShellFiles [
+python3Packages.callPackage ./python.nix {
+  inherit
     installShellFiles
-    python3Packages.shtab
+    lixPackageSets
+    mkShell
+    nix
+    nixVersions
+    nixos-rebuild-ng
+    nixosTests
     scdoc
-  ];
-
-  propagatedBuildInputs = [
-    # Make sure that we use the Nix package we depend on, not something
-    # else from the PATH for nix-{env,instantiate,build}. This is
-    # important, because NixOS defaults the architecture of the rebuilt
-    # system to the architecture of the nix-* binaries used. So if on an
-    # amd64 system the user has an i686 Nix package in her PATH, then we
-    # would silently downgrade the whole system to be i686 NixOS on the
-    # next reboot.
-    # The binary will be included in the wrapper for Python.
-    (lib.getBin nix)
-  ];
-
-  postPatch = ''
-    substituteInPlace nixos_rebuild/constants.py \
-      --subst-var-by executable ${executable} \
-      --subst-var-by withReexec ${lib.boolToString withReexec} \
-      --subst-var-by withShellFiles ${lib.boolToString withShellFiles}
-
-    substituteInPlace pyproject.toml \
-      --replace-fail nixos-rebuild ${executable}
-  '';
-
-  postInstall = lib.optionalString withShellFiles ''
-    scdoc < ${./nixos-rebuild.8.scd} > ${executable}.8
-    installManPage ${executable}.8
-
-    installShellCompletion --cmd ${executable} \
-      --bash <(shtab --shell bash nixos_rebuild.get_main_parser) \
-      --zsh <(shtab --shell zsh nixos_rebuild.get_main_parser)
-  '';
-
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
-
-  pytestFlags = [ "-vv" ];
-
-  makeWrapperArgs = lib.optionals (withTmpdir != null) [
-    "--set TMPDIR ${withTmpdir}"
-  ];
-
-  passthru =
-    let
-      python-with-pkgs = python3.withPackages (
-        ps: with ps; [
-          mypy
-          pytest
-          # this is to help development (e.g.: better diffs) inside devShell
-          # only, do not use its helpers like `mocker`
-          pytest-mock
-          ruff
-        ]
-      );
-    in
-    {
-      devShell = mkShell {
-        packages = [ python-with-pkgs ];
-        shellHook = ''
-          cd pkgs/by-name/ni/nixos-rebuild-ng/src || true
-        '';
-      };
-
-      tests = {
-        with_reexec = nixos-rebuild-ng.override {
-          withReexec = true;
-          withNgSuffix = false;
-        };
-        with_nix_latest = nixos-rebuild-ng.override {
-          nix = nixVersions.latest;
-        };
-        with_nix_stable = nixos-rebuild-ng.override {
-          nix = nixVersions.stable;
-        };
-        with_nix_2_28 = nixos-rebuild-ng.override {
-          # oldest supported version in nixpkgs
-          nix = nixVersions.nix_2_28;
-        };
-        with_lix_latest = nixos-rebuild-ng.override {
-          nix = lixPackageSets.latest.lix;
-        };
-        with_lix_stable = nixos-rebuild-ng.override {
-          nix = lixPackageSets.stable.lix;
-        };
-
-        inherit (nixosTests)
-          # FIXME: this test is disabled since it times out in @ofborg
-          # nixos-rebuild-install-bootloader-ng
-          nixos-rebuild-specialisations-ng
-          nixos-rebuild-target-host-ng
-          ;
-        repl = callPackage ./tests/repl.nix { };
-        # NOTE: this is a passthru test rather than a build-time test because we
-        # want to keep the build closures small
-        linters = runCommand "${pname}-linters" { nativeBuildInputs = [ python-with-pkgs ]; } ''
-          export MYPY_CACHE_DIR="$(mktemp -d)"
-          export RUFF_CACHE_DIR="$(mktemp -d)"
-
-          pushd ${src}
-          echo -e "\x1b[32m## run mypy\x1b[0m"
-          mypy .
-          echo -e "\x1b[32m## run ruff\x1b[0m"
-          ruff check .
-          echo -e "\x1b[32m## run ruff format\x1b[0m"
-          ruff format --check .
-          popd
-
-          touch $out
-        '';
-      };
-    };
-
-  meta = {
-    description = "Rebuild your NixOS configuration and switch to it, on local hosts and remote";
-    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-rebuild-ng";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    teams = [ lib.teams.nixos-rebuild ];
-    mainProgram = executable;
-  };
+    withNgSuffix
+    withReexec
+    withShellFiles
+    withTmpdir
+    ;
 }
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
new file mode 100644
index 000000000000..4317f810778f
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
@@ -0,0 +1,171 @@
+{
+  lib,
+
+  buildPythonApplication,
+  pkgs,
+  pytestCheckHook,
+  python,
+  setuptools,
+  shtab,
+
+  # Passed through from `./package.nix`.
+  installShellFiles,
+  lixPackageSets,
+  mkShell,
+  nix,
+  nixVersions,
+  nixos-rebuild-ng,
+  nixosTests,
+  runCommand,
+  scdoc,
+
+  # Override interface, required to be passed in from `./package.nix`.
+  withNgSuffix,
+  withReexec,
+  withShellFiles,
+  withTmpdir,
+}:
+let
+  executable = if withNgSuffix then "nixos-rebuild-ng" else "nixos-rebuild";
+in
+buildPythonApplication rec {
+  pname = "nixos-rebuild-ng";
+  version = lib.trivial.release;
+
+  src = ./src;
+
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = lib.optionals withShellFiles [
+    installShellFiles
+    shtab
+    scdoc
+  ];
+
+  propagatedBuildInputs = [
+    # Make sure that we use the Nix package we depend on, not something
+    # else from the PATH for nix-{env,instantiate,build}. This is
+    # important, because NixOS defaults the architecture of the rebuilt
+    # system to the architecture of the nix-* binaries used. So if on an
+    # amd64 system the user has an i686 Nix package in her PATH, then we
+    # would silently downgrade the whole system to be i686 NixOS on the
+    # next reboot.
+    # The binary will be included in the wrapper for Python.
+    (lib.getBin nix)
+  ];
+
+  postPatch = ''
+    substituteInPlace nixos_rebuild/constants.py \
+      --subst-var-by executable ${executable} \
+      --subst-var-by withReexec ${lib.boolToString withReexec} \
+      --subst-var-by withShellFiles ${lib.boolToString withShellFiles}
+
+    substituteInPlace pyproject.toml \
+      --replace-fail nixos-rebuild ${executable}
+  '';
+
+  postInstall = lib.optionalString withShellFiles ''
+    scdoc < ${./nixos-rebuild.8.scd} > ${executable}.8
+    installManPage ${executable}.8
+
+    installShellCompletion --cmd ${executable} \
+      --bash <(shtab --shell bash nixos_rebuild.get_main_parser) \
+      --zsh <(shtab --shell zsh nixos_rebuild.get_main_parser)
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlags = [ "-vv" ];
+
+  makeWrapperArgs = lib.optionals (withTmpdir != null) [
+    "--set TMPDIR ${withTmpdir}"
+  ];
+
+  passthru =
+    let
+      python-with-pkgs = python.withPackages (
+        ps: with ps; [
+          mypy
+          pytest
+          # this is to help development (e.g.: better diffs) inside devShell
+          # only, do not use its helpers like `mocker`
+          pytest-mock
+          ruff
+        ]
+      );
+    in
+    {
+      devShell = mkShell {
+        packages = [ python-with-pkgs ];
+        shellHook = ''
+          cd pkgs/by-name/ni/nixos-rebuild-ng/src || true
+        '';
+      };
+
+      tests = {
+        with_reexec = nixos-rebuild-ng.override {
+          withReexec = true;
+          withNgSuffix = false;
+        };
+
+        with_nix_latest = nixos-rebuild-ng.override {
+          nix = nixVersions.latest;
+        };
+
+        with_nix_stable = nixos-rebuild-ng.override {
+          nix = nixVersions.stable;
+        };
+
+        with_nix_2_28 = nixos-rebuild-ng.override {
+          # oldest supported version in nixpkgs
+          nix = nixVersions.nix_2_28;
+        };
+
+        with_lix_latest = nixos-rebuild-ng.override {
+          nix = lixPackageSets.latest.lix;
+        };
+
+        with_lix_stable = nixos-rebuild-ng.override {
+          nix = lixPackageSets.stable.lix;
+        };
+
+        inherit (nixosTests)
+          # FIXME: this test is disabled since it times out in @ofborg
+          # nixos-rebuild-install-bootloader-ng
+          nixos-rebuild-specialisations-ng
+          nixos-rebuild-target-host-ng
+          ;
+
+        repl = pkgs.callPackage ./tests/repl.nix { };
+
+        # NOTE: this is a passthru test rather than a build-time test because we
+        # want to keep the build closures small
+        linters = runCommand "${pname}-linters" { nativeBuildInputs = [ python-with-pkgs ]; } ''
+          export MYPY_CACHE_DIR="$(mktemp -d)"
+          export RUFF_CACHE_DIR="$(mktemp -d)"
+
+          pushd ${src}
+          echo -e "\x1b[32m## run mypy\x1b[0m"
+          mypy .
+          echo -e "\x1b[32m## run ruff\x1b[0m"
+          ruff check .
+          echo -e "\x1b[32m## run ruff format\x1b[0m"
+          ruff format --check .
+          popd
+
+          touch $out
+        '';
+      };
+    };
+
+  meta = {
+    description = "Rebuild your NixOS configuration and switch to it, on local hosts and remote";
+    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-rebuild-ng";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    teams = [ lib.teams.nixos-rebuild ];
+    mainProgram = executable;
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix b/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix
index 1a614e8d8655..a5a1322860e2 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix
@@ -1,11 +1,11 @@
 {
   lib,
+  stdenv,
   expect,
   nix,
   nixos-rebuild-ng,
   path,
   runCommand,
-  stdenv,
   writeText,
 }:
 let
