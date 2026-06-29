From: "xoconoch" <github@cordovault.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 00:32:16 +0000
Message-ID: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
In-Reply-To: <536489@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489/commits/5906cd4bb06d10bdb6b8cb65a51c89db97bfcb0a
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 .../build-openscad-package/default.nix        | 71 ++++++++++++++++
 pkgs/build-support/openscad/tests/default.nix | 81 +++++++++++++++++++
 pkgs/by-name/op/openscad/package.nix          | 30 ++++---
 pkgs/by-name/op/openscad/wrapper.nix          | 37 +++++++++
 pkgs/test/default.nix                         |  2 +
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/openscad-packages.nix          | 16 ++++
 7 files changed, 228 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/build-support/build-openscad-package/default.nix
 create mode 100644 pkgs/build-support/openscad/tests/default.nix
 create mode 100644 pkgs/by-name/op/openscad/wrapper.nix
 create mode 100644 pkgs/top-level/openscad-packages.nix

diff --git a/pkgs/build-support/build-openscad-package/default.nix b/pkgs/build-support/build-openscad-package/default.nix
new file mode 100644
index 000000000000..11bebe1bfb09
--- /dev/null
+++ b/pkgs/build-support/build-openscad-package/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenvNoCC,
+  buildPackages,
+}:
+
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      version,
+      libName ? pname,
+      installTargets ? [ "." ],
+
+      ...
+    }@args:
+
+    {
+      inherit
+        pname
+        version
+        libName
+        installTargets
+        ;
+
+      __structuredAttrs = true;
+      name = "openscad-package-${finalAttrs.pname}-${finalAttrs.version}";
+
+      strictDeps = true;
+
+      # Use the interactive Bash shell (with readline support) for the compgen shell built-in.
+      realBuilder = lib.getExe buildPackages.bash;
+
+      installPhase =
+        args.installPhase or ''
+          runHook preInstall
+
+          installDir="$out/share/openscad/libraries/$libName"
+          mkdir -p "$installDir"
+
+          for _target in "''${installTargets[@]}"; do
+            _targetDirName="$(dirname "$_target")"
+            _targetBaseName="$(basename "$_target")"
+            # Support globs using Bash's compgen built-in.
+            (
+              if [[ "$_targetDirName" != "." ]]; then
+                if ! cd "$_targetDirName"; then
+                  echo "ERROR: $name: Fails to switch to the dirname of $_target -- $_targetDirName" >&2
+                  exit 1
+                fi
+              fi
+              if [[ "$_targetBaseName" == "." ]]; then
+                echo "$_targetBaseName"
+              else
+                if ! compgen -G "$_targetBaseName"; then
+                  echo "ERROR: $name: Glob $_target does not match any files or directories." >&2
+                  exit 1
+                fi
+              fi
+            # Keep the number of input files per batch under Bash's command length limitation.
+            ) | while read -r _line; do
+              printf "%s/%s\0" "$_targetDirName" "$_line"
+            done | xargs -0 cp -r -t "$installDir"
+          done
+
+          runHook postInstall
+        '';
+    };
+}
diff --git a/pkgs/build-support/openscad/tests/default.nix b/pkgs/build-support/openscad/tests/default.nix
new file mode 100644
index 000000000000..598eada95b77
--- /dev/null
+++ b/pkgs/build-support/openscad/tests/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  runCommand,
+  openscad,
+  openscadPackages,
+}:
+
+let
+  # We may add more libraries as they get added
+  dummySrc = runCommand "mock-chaotic-repo" { } ''
+    mkdir -p $out/modules \
+             $out/unwanted-clutter \
+             $out/utils \
+             $out/"folder with spaces" \
+             $out/empty-dir \
+             $out/glob-char-\* \
+             $out/dot-files
+
+    echo "module main_core() { sphere(10); }" > $out/core.scad
+    echo "module main_utils() { cube(5); }" > $out/utils.scad
+    echo "module nested_mod() { cylinder(10); }" > $out/modules/shapes.scad
+    echo "module math_helpers() { cube(2); }" > $out/utils/math.scad
+
+    echo "module spaced() { sphere(1); }" > $out/"my file.scad"
+
+    echo "module weird() { echo(\"weird\"); }" > $out/glob-char-\*/actual.scad
+
+    echo "secret config" > $out/modules/.hidden-config
+
+    echo "print('broken script')" > $out/unwanted-clutter/dont_copy_me.py
+    echo "unwanted markdown" > $out/README.md
+  '';
+
+  openscadPackagesOverridden = openscadPackages.overrideScope (
+    openscadFinal: openscadPrev: {
+      dummylib = openscadFinal.buildOpenSCADPackage {
+        pname = "dummylib";
+        version = "1.0.0";
+        libName = "dummylib";
+        src = dummySrc;
+        installTargets = [
+          "core.scad"
+          "modules"
+          "my file.scad"
+          "glob-char-*"
+          "utils/*.scad"
+        ];
+      };
+    }
+  );
+
+  wrappedOpenscad = openscad.override {
+    openscadPackages = openscadPackagesOverridden;
+  };
+in
+lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+  withPackages-glob-test =
+    runCommand "openscad-withPackages-glob-test"
+      {
+        nativeBuildInputs = [
+          (wrappedOpenscad.withPackages (ps: [ ps.dummylib ]))
+        ];
+      }
+      ''
+        openscad -o test.3mf - <<EOF
+        use <dummylib/core.scad>
+        use <dummylib/modules/shapes.scad>
+        use <dummylib/my file.scad>
+        use <dummylib/glob-char-*/actual.scad>
+        use <dummylib/math.scad>
+
+        main_core();
+        nested_mod();
+        spaced();
+        weird();
+        math_helpers();
+        EOF
+        touch $out
+      '';
+}
diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
index 7cf1da9371b2..e7f21c4c9df1 100644
--- a/pkgs/by-name/op/openscad/package.nix
+++ b/pkgs/by-name/op/openscad/package.nix
@@ -30,9 +30,11 @@
   wayland-protocols,
   wrapGAppsHook3,
   cairo,
+  callPackage,
   openscad,
   runCommand,
   versionCheckHook,
+  openscadPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -209,16 +211,22 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "openscad";
   };
 
-  passthru.tests = {
-    lib3mf_support =
-      runCommand "${finalAttrs.pname}-lib3mf-support-test"
-        {
-          nativeBuildInputs = [ finalAttrs.finalPackage ];
-        }
-        ''
-          echo "cube([1, 1, 1]);" | openscad -o cube.3mf -
-          echo "import(\"cube.3mf\");" | openscad -o cube-import.3mf -
-          mv cube-import.3mf $out
-        '';
+  passthru = {
+    tests = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+      lib3mf_support =
+        runCommand "${finalAttrs.pname}-lib3mf-support-test"
+          {
+            nativeBuildInputs = [ finalAttrs.finalPackage ];
+          }
+          ''
+            echo "cube([1, 1, 1]);" | openscad -o cube.3mf -
+            echo "import(\"cube.3mf\");" | openscad -o cube-import.3mf -
+            mv cube-import.3mf $out
+          '';
+    };
+    withPackages = callPackage ./wrapper.nix {
+      openscad = finalAttrs.finalPackage;
+      inherit openscadPackages;
+    };
   };
 })
diff --git a/pkgs/by-name/op/openscad/wrapper.nix b/pkgs/by-name/op/openscad/wrapper.nix
new file mode 100644
index 000000000000..e97890697573
--- /dev/null
+++ b/pkgs/by-name/op/openscad/wrapper.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  makeWrapper,
+  symlinkJoin,
+  buildEnv,
+  openscad,
+  openscadPackages,
+}:
+
+f:
+
+assert lib.assertMsg (lib.isFunction f)
+  "openscad.withPackages: Expected `f` to be callable (e.g., 'ps: [ ps.bosl2 ]'), but received a ${lib.typeOf f}.";
+
+let
+  selectedPackages = f openscadPackages;
+in
+
+symlinkJoin {
+  name = "${openscad.pname}-with-packages-${openscad.version}";
+  paths = [ openscad ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    rm $out/bin/openscad
+
+    # Add the OPENSCADPATH environment variable
+    makeWrapper ${openscad}/bin/openscad $out/bin/openscad \
+      --set OPENSCADPATH ${lib.makeSearchPath "share/openscad/libraries" selectedPackages}
+  '';
+
+  passthru = {
+    unwrapped = openscad;
+    withPackages = openscad.withPackages;
+  };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 63e8e2b32aae..76933b4b7e3a 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -271,4 +271,6 @@ in
   );
 
   home-assistant-components = recurseIntoAttrs pkgs.home-assistant.tests.components;
+
+  openscad = recurseIntoAttrs (callPackage ../build-support/openscad/tests { });
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89e8ab34a9ae..8822a4c52eb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2670,6 +2670,8 @@ with pkgs;
     openrgb-plugin-hardwaresync
   ];
 
+  openscadPackages = lib.recurseIntoAttrs (callPackage ../top-level/openscad-packages.nix { });
+
   opensshPackages = dontRecurseIntoAttrs (callPackage ../tools/networking/openssh { });
 
   openssh = opensshPackages.openssh.override {
diff --git a/pkgs/top-level/openscad-packages.nix b/pkgs/top-level/openscad-packages.nix
new file mode 100644
index 000000000000..41192ee82791
--- /dev/null
+++ b/pkgs/top-level/openscad-packages.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  newScope,
+  openscad,
+}:
+
+let
+  openscadOrig = openscad;
+in
+lib.makeScope newScope (
+  self:
+  lib.recurseIntoAttrs {
+    buildOpenSCADPackage = self.callPackage ../build-support/build-openscad-package { };
+    openscad = openscadOrig.override { openscadPackages = self; };
+  }
+)
