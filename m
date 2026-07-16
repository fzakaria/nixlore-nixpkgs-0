From: "xaltsc" <hey+dev@xaltsc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kalamine: add setup hook and helper functions
Date: Thu, 16 Jul 2026 02:38:24 +0000
Message-ID: <542443.patch.835a38402866@nixpkgs.nixlore.dev>
In-Reply-To: <542443@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443/commits/835a38402866358be790eb9b3fecfb07de2a5814
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a tool that builds keymaps for various OSs. As such, it
should be usable in a derivation to build these keymaps. Adding a setup
hook allows for that.

Helper functions were also added for convenience.
---
 pkgs/by-name/ka/kalamine/fromDir.nix    |  65 ++++++++++++
 pkgs/by-name/ka/kalamine/fromLayout.nix |  67 ++++++++++++
 pkgs/by-name/ka/kalamine/package.nix    |  63 ++++++++++++
 pkgs/by-name/ka/kalamine/setup-hook.sh  |  49 +++++++++
 pkgs/by-name/ka/kalamine/tests.nix      | 129 ++++++++++++++++++++++++
 pkgs/by-name/ka/kalamine/time.patch     |  26 +++++
 6 files changed, 399 insertions(+)
 create mode 100644 pkgs/by-name/ka/kalamine/fromDir.nix
 create mode 100644 pkgs/by-name/ka/kalamine/fromLayout.nix
 create mode 100644 pkgs/by-name/ka/kalamine/setup-hook.sh
 create mode 100644 pkgs/by-name/ka/kalamine/tests.nix
 create mode 100644 pkgs/by-name/ka/kalamine/time.patch

diff --git a/pkgs/by-name/ka/kalamine/fromDir.nix b/pkgs/by-name/ka/kalamine/fromDir.nix
new file mode 100644
index 000000000000..604a93eea78d
--- /dev/null
+++ b/pkgs/by-name/ka/kalamine/fromDir.nix
@@ -0,0 +1,65 @@
+{
+  callPackage,
+  lib,
+  kalamine,
+}:
+let
+  filterOutNullValues = lib.filterAttrs (_: v: !isNull v);
+in
+# Creates a derivation from a directory containing TOML files. Can be used as a generic builder as well
+src:
+{
+  # Let mkDerivation fail on its own if not enough attributes are set.
+  name ? null,
+  pname ? null,
+  version ? null,
+  homepage ? null,
+  description ? null,
+  args ? null, # kalamineBuildArgs
+  extraDerivationArgs ? { },
+
+  name8 ? null, # for fromLayout, the names of the files in the output.
+
+  dontUnpack ? null,
+}:
+callPackage (
+  { kalamine, stdenvNoCC }:
+  stdenvNoCC.mkDerivation (
+    finalAttrs:
+    lib.mergeAttrsList [
+      (filterOutNullValues {
+        inherit
+          pname
+          version
+          name
+          dontUnpack
+          ;
+        kalamineBuildArgs = args;
+        kalamineName8 = name8;
+        passthru =
+          if isNull name8 then
+            null
+          else
+            {
+              inherit name8;
+
+              # easier access to resulting files
+              getFile = sfx: "${finalAttrs.finalPackage}/${name8}.${sfx}";
+            };
+      })
+      {
+        strictDeps = true;
+        __structuredArgs = true;
+        inherit src;
+        nativeBuildInputs = [ kalamine ];
+        meta = filterOutNullValues { inherit description homepage; };
+      }
+      (
+        if builtins.typeOf extraDerivationArgs == "lambda" then
+          extraDerivationArgs finalAttrs
+        else
+          extraDerivationArgs
+      )
+    ]
+  )
+) { inherit kalamine; } # use finalPackage instead of package from pkgs.
diff --git a/pkgs/by-name/ka/kalamine/fromLayout.nix b/pkgs/by-name/ka/kalamine/fromLayout.nix
new file mode 100644
index 000000000000..0049d8b4135e
--- /dev/null
+++ b/pkgs/by-name/ka/kalamine/fromLayout.nix
@@ -0,0 +1,67 @@
+{
+  writeText,
+  writers,
+  lib,
+  fromDir,
+}:
+# Creates a derivation from various formats compatible with the TOML spec expected by kalamine
+layout:
+# Can be either an actual TOML file, a derivation building a TOML file (like `fetchurl { url = ".../file.toml"; ...}`),
+# a TOML string, or a nix attrset representing a TOML file
+# All must be parseable by kalamine.
+let
+  attributes =
+    if
+      (
+        ((builtins.isString layout && lib.hasPrefix "/" layout) || builtins.isPath layout)
+        && (builtins.pathExists layout)
+      )
+      || lib.isDerivation layout
+    then # TOML file case; `pathExists` because it accepts both strings and paths
+      let
+        layoutFile = if lib.isDerivation layout then "${layout}" else layout; # we expect a path always
+      in
+      {
+        tomlFile = layoutFile;
+        parsedLayout = fromTOML (builtins.readFile layoutFile);
+      }
+    else if builtins.isString layout then # TOML string case
+      let
+        parsedLayout = fromTOML layout;
+      in
+      {
+        tomlFile = writeText "${parsedLayout.name8 or "kalamine"}-layout.toml" layout;
+        inherit parsedLayout;
+      }
+    else if builtins.isAttrs layout then # Attrset case
+      {
+        parsedLayout = layout;
+        tomlFile = writers.writeTOML "${layout.name8 or "kalamine"}-layout.toml" layout;
+      }
+    else
+      throw "The layout must be either a valid TOML file, a valid TOML string, or an attrset; all valid for kalamine to use.";
+  inherit (attributes) tomlFile parsedLayout;
+in
+{
+  name ? null,
+  pname ? parsedLayout.name8 or null,
+  version ? parsedLayout.version or null,
+  description ? parsedLayout.description or null,
+  homepage ? parsedLayout.url or null,
+  args ? null, # kalamineBuildArgs
+  extraDerivationArgs ? { },
+  name8 ? parsedLayout.name8 or null,
+}:
+fromDir tomlFile {
+  inherit
+    name
+    pname
+    version
+    description
+    homepage
+    args
+    extraDerivationArgs
+    name8
+    ;
+  dontUnpack = true;
+}
diff --git a/pkgs/by-name/ka/kalamine/package.nix b/pkgs/by-name/ka/kalamine/package.nix
index 5963e2cd1375..a2f882d8bbae 100644
--- a/pkgs/by-name/ka/kalamine/package.nix
+++ b/pkgs/by-name/ka/kalamine/package.nix
@@ -1,7 +1,16 @@
 {
   lib,
+
+  # for passthrus
+  callPackage,
+  runCommand,
+  writeText,
+  writers,
+
   python3Packages,
+
   fetchFromGitHub,
+
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -20,6 +29,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-9R8N5p+VNuiqTl3a0SSmJEVg3Ol76nROf43GsdOdJL8=";
   };
 
+  patches = [
+    # Ensure that all files at generated at epoch.
+    ./time.patch
+  ];
+
   build-system = [
     python3Packages.hatchling
   ];
@@ -48,6 +62,55 @@ python3Packages.buildPythonApplication (finalAttrs: {
   versionCheckProgramArg = "version";
   versionCheckKeepEnvironment = [ "HOME" ];
 
+  # kalamine can be used as a `nativeBuildInputs` to produce keymaps
+  # A minimal example use is the following:
+  # ```nix
+  # stdenvNoCC.mkDerivation (finalAttrs: {
+  #   name = "my-layout";
+  #   src = ...; # can be a toml file or a directory containing toml files or something else
+  #
+  #   # In the else case above, set the following if `src` does not contain the keymap(s) at its root
+  #   sourceRoot = "${finalAttrs.src.name}/path/to/keymaps";
+  #
+  #   __structuredAttrs = true; # important for the correct expansion of arguments below.
+  #   kalamineBuildArgs = [ "--angle-mod" ]; # cf. kalamine build docs. Empty if unset.
+  #
+  #   nativeBuildInputs = [ kalamine ];
+  # })
+  # ```
+  #
+  # If kalamine needs to be a `nativeBuildInput`, but you don't need the setup hook, set `dontUseKalamineBuild = true;`
+  setupHooks = ./setup-hook.sh;
+
+  passthru = {
+    tests = import ./tests.nix {
+      inherit
+        lib
+        callPackage
+        runCommand
+        ;
+      kalamine = finalAttrs.finalPackage;
+    };
+
+    # Example usage:
+    # `pkgs.kalamine.fromDir "${myBigRepo}/keymaps" { pname = "myKeymapsSet"; version = "0.0.1"; }`
+    # This is a shorthand function for use in configurations; use the setup hook if you need a proper derivation.
+    fromDir = import ./fromDir.nix {
+      inherit callPackage lib;
+      kalamine = finalAttrs.finalPackage;
+    };
+
+    # Example usage:
+    # `pkgs.kalamine.fromLayout ./myLayout.toml {}`
+    # Some attributes are inferred from the kalamine TOML spec and are overridable in the last attrset.
+    # Refer to the function definition for documentation.
+    # This is a shorthand function for use in configurations; use the setup hook if you need a proper derivation.
+    fromLayout = import ./fromLayout.nix {
+      inherit writeText writers lib;
+      inherit (finalAttrs.passthru) fromDir;
+    };
+  };
+
   meta = {
     description = "Keyboard Layout Maker";
     homepage = "https://github.com/OneDeadKey/kalamine/";
diff --git a/pkgs/by-name/ka/kalamine/setup-hook.sh b/pkgs/by-name/ka/kalamine/setup-hook.sh
new file mode 100644
index 000000000000..bbae9fd09349
--- /dev/null
+++ b/pkgs/by-name/ka/kalamine/setup-hook.sh
@@ -0,0 +1,49 @@
+if [ "${dontUnpack-}" == "1" ]; then
+  # When not unpacking, we assume the source is a TOML file
+  # which will not be copied into the cwd of the build phase
+  export KALAMINE_KEYMAP_PATH="${src-}"
+else
+  export KALAMINE_KEYMAP_PATH="."
+fi
+
+kalamineBuild() {
+  local KEYMAP_PATH="$1"
+
+  if [ -f "${KEYMAP_PATH}" ]; then
+    kalamine build "${kalamineBuildArgs[@]}" "${KEYMAP_PATH}"
+  elif [ -d "${KEYMAP_PATH}" ]; then
+    kalamine build "${kalamineBuildArgs[@]}" "${KEYMAP_PATH}"/*.toml
+  fi
+}
+
+kalamineBuildPhase() {
+  runHook preBuild
+
+  kalamineBuild "${KALAMINE_KEYMAP_PATH}"
+
+  runHook postBuild
+}
+
+kalamineInstall() {
+  mkdir $out
+  mv dist/* $out/
+}
+
+kalamineInstallPhase() {
+  runHook preInstall
+
+  kalamineInstall
+
+  runHook postInstall
+}
+
+
+if [ "${dontUseKalamineBuild-}" != "1" ]; then
+  if [ -z "${buildPhase-}" ]; then
+    buildPhase=kalamineBuildPhase
+  fi
+
+  if [ -z "${installPhase-}" ]; then
+    installPhase=kalamineInstallPhase
+  fi
+fi
diff --git a/pkgs/by-name/ka/kalamine/tests.nix b/pkgs/by-name/ka/kalamine/tests.nix
new file mode 100644
index 000000000000..4561ffde1ad1
--- /dev/null
+++ b/pkgs/by-name/ka/kalamine/tests.nix
@@ -0,0 +1,129 @@
+{
+  callPackage,
+  runCommand,
+
+  kalamine,
+  lib,
+}:
+let
+  sumfile =
+    angle: intl:
+    runCommand
+      "kalamine-sumfile${lib.optionalString angle "-angle"}${lib.optionalString intl "-q-intl"}.sum"
+      { }
+      ''
+        ${lib.getExe kalamine} build ${lib.optionalString angle "--angle-mod"} ${kalamine.src}/layouts/${if intl then "intl" else "*"}.toml
+        cd dist
+        sha256sum * > $out
+      '';
+
+  baseDerivation =
+    {
+      kalamine, # needs to be overriden in case something overrides it
+      stdenvNoCC,
+
+      src,
+      pname-suffix ? "",
+      angleMod ? false,
+      onlyIntl ? false,
+      dontUnpack ? false,
+    }:
+    stdenvNoCC.mkDerivation (finalAttrs: {
+      __structuredAttrs = true;
+
+      inherit (kalamine) version;
+      pname = "kalamine-setuphook-test${pname-suffix}";
+
+      inherit src dontUnpack;
+
+      kalamineBuildArgs = lib.optionals angleMod [ "--angle-mod" ];
+      nativeBuildInputs = [ kalamine ];
+
+      doCheck = true;
+      checkPhase = ''
+        (cd dist && sha256sum --strict -c "${sumfile angleMod onlyIntl}")
+      '';
+    });
+
+  # only q-intl supports the angle mod, hence why we use it for tests
+  singleLayout = "${kalamine.src}/layouts/intl.toml";
+  layoutDir = "${kalamine.src}/layouts";
+
+  layoutDirPkg =
+    angle:
+    (kalamine.fromDir layoutDir (
+      { name = "test"; } // (lib.optionalAttrs angle { args = [ "--angle-mod" ]; })
+    ));
+
+  mkSingleTest =
+    sfx: layout: angle:
+    let
+      layoutPkg = kalamine.fromLayout layout (lib.optionalAttrs angle { args = [ "--angle-mod" ]; });
+    in
+    runCommand "kalamine-function-test-${sfx}" { } ''
+      cd ${layoutPkg}
+      sha256sum --strict -c ${sumfile angle true}
+      touch $out
+    '';
+
+  mkFunctionsWithDirTest =
+    angle:
+    runCommand "kalamine-function-wDir-test${lib.optionalString angle "-angle"}" { } ''
+      cd ${layoutDirPkg angle}
+      sha256sum --strict -c ${sumfile angle false}
+      touch $out
+    '';
+in
+rec {
+  withFile = callPackage baseDerivation {
+    inherit kalamine;
+    src = "${kalamine.src}/layouts/intl.toml";
+    pname-suffix = "withFile";
+    onlyIntl = true;
+    dontUnpack = true;
+  };
+  withFile-angle = withFile.override {
+    angleMod = true;
+    pname-suffix = "withFile-angle";
+  };
+
+  withDir = callPackage baseDerivation {
+    inherit kalamine;
+    src = "${kalamine.src}/layouts";
+    pname-suffix = "withDir";
+  };
+
+  withDir-angle = withDir.override {
+    angleMod = true;
+    pname-suffix = "withDir-angle";
+  };
+
+  withDir-sourceRoot = callPackage (
+    {
+      kalamine,
+      stdenvNoCC,
+    }:
+    stdenvNoCC.mkDerivation (finalAttrs: {
+      __structuredAttrs = true;
+
+      inherit (kalamine) version src;
+      sourceRoot = "${finalAttrs.src.name}/layouts";
+      pname = "kalamine-setuphook-test-with-sourceRoot";
+
+      nativeBuildInputs = [ kalamine ];
+
+      doCheck = true;
+      checkPhase = ''
+        (cd dist && sha256sum --strict -c "${sumfile false false}")
+      '';
+    })
+  ) { inherit kalamine; };
+
+  functionsWithFile = mkSingleTest "file" singleLayout false;
+  functionsWithFile-angle = mkSingleTest "file-angle" singleLayout true;
+  functionsWithTOMLvar = mkSingleTest "TOML-var" (builtins.readFile singleLayout) false;
+  functionsWithAttrset = mkSingleTest "attrset" (fromTOML (builtins.readFile singleLayout)) false;
+
+  functionsWithDir = mkFunctionsWithDirTest false;
+  functionsWithDir-angle = mkFunctionsWithDirTest true;
+}
diff --git a/pkgs/by-name/ka/kalamine/time.patch b/pkgs/by-name/ka/kalamine/time.patch
new file mode 100644
index 000000000000..1e94186d7a56
--- /dev/null
+++ b/pkgs/by-name/ka/kalamine/time.patch
@@ -0,0 +1,26 @@
+diff --git a/kalamine/template.py b/kalamine/template.py
+index bdf786e..b738d5f 100644
+--- a/kalamine/template.py
++++ b/kalamine/template.py
+@@ -32,7 +32,7 @@ def substitute_token(text: str, token: str, value: str) -> str:
+ 
+ 
+ def load_tpl(layout: "KeyboardLayout", ext: str, tpl: str = "base") -> str:
+-    date = datetime.date.today().isoformat()
++    date = datetime.date.fromtimestamp(0).isoformat()
+     if tpl == "base":
+         if layout.has_altgr or ext.startswith(".RC"):
+             tpl = "full"
+diff --git a/kalamine/xkb_manager.py b/kalamine/xkb_manager.py
+index 9ea8aad..6169312 100644
+--- a/kalamine/xkb_manager.py
++++ b/kalamine/xkb_manager.py
+@@ -36,7 +36,7 @@ XKB_ROOT = Path(environ.get("XKB_CONFIG_ROOT") or "/usr/share/X11/xkb/")
+ 
+ WAYLAND = wayland_running()
+ 
+-KALAMINE_MARK = f"Generated by kalamine on {datetime.date.today().isoformat()}"
++KALAMINE_MARK = f"Generated by kalamine on {datetime.date.fromtimestamp(0).isoformat()}"
+ XKB_RULES_HEADER = f"""\
+ <?xml version="1.0" encoding="UTF-8"?>
+ <!DOCTYPE xkbConfigRegistry SYSTEM "xkb.dtd">
