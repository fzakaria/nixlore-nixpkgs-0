From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] pkgs.configFiles: init
Date: Fri, 23 Oct 2026 14:13:16 +0000
Message-ID: <577887.patch.9c8d1824f88a@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/9c8d1824f88a44193218e4c08ff98dc7a0115baa
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A program takes its configuration from one or more files. In nixpkgs, the
options that describe that configuration, and the code that writes the files,
live in a NixOS module. A system that does not use NixOS is thus not able to
use them, although nothing in that pair depends on NixOS.

`pkgs.configFiles` puts that pair in a module that any system is able to
evaluate. Write its inputs in `config-files.nix` in
`modules/generic/pkgs/by-name/<shard>/<package>`, and expose the result, and
the module of the program, in `passthru`. A NixOS module imports
`config-files.nix` by path, puts the `module` output next to the options that
only NixOS has, and does not repeat the declarations. A system that does not
use NixOS calls `eval` and gets the same files.

The import by path keeps the package out of the evaluation of NixOS. The
sandbox that builds the option documentation has `modules`, thus it has the
files. The package gets the files from the `path` argument of `callPackage`,
because a file in `pkgs/by-name` must not refer to a path outside of its
package directory. The dummy `pkgs` of the sandbox is now its own `pkgs`
argument, so that the modules of `pkgs.configFiles` can use `pkgs.formats`.

The evaluation adds a `portable.files` option, of the type that
`pkgs.generatedFiles` gives, and two read-only outputs of those files:
`portable.entries`, from the `target` to the `source` of each enabled file,
and `portable.directory`, that holds the files at those paths. The `portable`
prefix keeps these options apart from the options of the program, and from
the options that NixOS adds next to them. `portable` is not a submodule, thus
other modules can declare more options in it, for example an option for
the command line of the program.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/lib/eval-cacheable-options.nix         |  13 +-
 pkgs/pkgs-lib/config-files.nix               | 295 +++++++++++++++++++
 pkgs/pkgs-lib/default.nix                    |   6 +
 pkgs/pkgs-lib/tests/config-files-package.nix |  16 +
 pkgs/pkgs-lib/tests/config-files-program.nix |  26 ++
 pkgs/pkgs-lib/tests/config-files.nix         | 195 ++++++++++++
 pkgs/pkgs-lib/tests/default.nix              |   1 +
 pkgs/top-level/all-packages.nix              |   1 +
 8 files changed, 549 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/pkgs-lib/config-files.nix
 create mode 100644 pkgs/pkgs-lib/tests/config-files-package.nix
 create mode 100644 pkgs/pkgs-lib/tests/config-files-program.nix
 create mode 100644 pkgs/pkgs-lib/tests/config-files.nix

diff --git a/nixos/lib/eval-cacheable-options.nix b/nixos/lib/eval-cacheable-options.nix
index 9641d8d8d422..f3e20be3182b 100644
--- a/nixos/lib/eval-cacheable-options.nix
+++ b/nixos/lib/eval-cacheable-options.nix
@@ -12,10 +12,15 @@ let
   modulesPath = "${nixosPath}/modules";
   # dummy pkgs set that contains no packages, only `pkgs.lib` from the full set.
   # not having `pkgs.lib` causes all users of `pkgs.formats` to fail.
-  pkgs = import pkgsLibPath {
-    inherit lib;
-    pkgs = null;
-  };
+  # The set is its own `pkgs`, so that `pkgs.configFiles` can use
+  # `pkgs.generatedFiles`, and give `formats` to its `moduleFiles`.
+  pkgs = lib.fix (
+    self:
+    import pkgsLibPath {
+      inherit lib;
+      pkgs = self;
+    }
+  );
   utils = import "${nixosPath}/lib/utils.nix" {
     inherit config lib;
     pkgs = null;
diff --git a/pkgs/pkgs-lib/config-files.nix b/pkgs/pkgs-lib/config-files.nix
new file mode 100644
index 000000000000..4a31f86f0fab
--- /dev/null
+++ b/pkgs/pkgs-lib/config-files.nix
@@ -0,0 +1,295 @@
+# Tests in: ./tests/config-files.nix
+{ lib, pkgs }:
+
+/**
+  A module system evaluation that maps options to the configuration files of a
+  program.
+
+  A program takes its configuration from one or more files. The options that
+  describe that configuration, and the code that writes the files, belong
+  together, and they do not depend on NixOS. This function puts that pair in a
+  module that any system is able to evaluate.
+
+  Write the inputs of this function in a `config-files.nix` file in
+  `modules/generic/pkgs/by-name/<shard>/<package>`, and the modules in more
+  files next to it. The package gets this directory from the `path` argument of
+  `callPackage`, see "Modules of a package" in the Nixpkgs manual. The package
+  exposes the result as `passthru.configFiles`, and the file of the program as
+  `passthru.configModule`. A NixOS module imports `config-files.nix` by path,
+  puts `module` next to the options that only NixOS has, and does not repeat the
+  declarations. A system that is not NixOS calls `eval` and gets the same files.
+
+  The NixOS module does not use the attribute of the package, because NixOS
+  evaluates the types of all options, also when the service is not enabled,
+  and the sandbox that builds the option documentation has no packages. Thus
+  an overlay that changes `passthru.configFiles` of the package does not
+  change the NixOS options. The sandbox has the files, because it has
+  `modules`.
+
+  The evaluation does not give a `pkgs` module argument, because a modular
+  service must not get the complete package set from the modules that it
+  imports. A module that needs a package goes in `moduleFiles`. Such a file is
+  a function that takes the packages that it needs and returns a module, as
+  the `service.nix` file of a modular service is. This function gets each
+  argument from `pkgs` by name, and only when the module uses the value. Thus
+  the sandbox can evaluate the options of a module that needs a package only to
+  build its files.
+
+  A type cannot depend on the value of an option. Thus, if the user sets the
+  `package` option of a NixOS service to a different version of the program,
+  the options do not change.
+
+  The evaluation adds a `portable.files` option, of the type that
+  `pkgs.generatedFiles` gives, and two read-only outputs of those files:
+  `portable.entries`, from the `target` to the `source` of each enabled file,
+  and `portable.directory`, that holds the files at those paths. Use
+  `portable.entries` to read the files without the cost of a directory. A
+  module sets `portable.files`, and reads the options that it declares
+  itself. The `portable` prefix keeps these options apart from the options of
+  the program, and from the options that NixOS adds next to them. `portable`
+  is not a submodule, thus other modules can declare more options in it.
+
+  # Inputs
+
+  `name`
+  : Name of the program. It is the prefix of the name of every derivation
+    that the evaluation builds.
+
+  `modules`
+  : Modules that declare the options of the program, and that set
+    `portable.files` from them.
+
+  `moduleFiles`
+  : Paths of files that do the same as `modules`, for a module that needs
+    packages. Each file has the form `{ formats }: { config, lib, ... }: { }`.
+    The first function asks for attributes of `pkgs`. A default value of an
+    argument of this function has no effect. A path that occurs more than once
+    evaluates once.
+
+  `extraFileModules`
+  : Modules to add to every file, as `extraModules` of `pkgs.generatedFiles`.
+
+  # Type
+
+  ```
+  configFiles :: {
+    name :: String,
+    modules :: [ Module ],
+    moduleFiles :: [ Path ],
+    extraFileModules :: [ Module ],
+  } -> {
+    module :: Module,
+    type :: Type,
+    eval :: ([ Module ] | Module) -> AttrSet,
+    files :: {
+      type :: Type,
+      toEntries :: AttrsOf File -> AttrsOf Path,
+      toDirectory :: String -> AttrsOf File -> Derivation,
+    },
+  }
+  ```
+
+  # Outputs
+
+  `module`
+  : The whole configuration as one module. Add it to the module list of a
+    submodule to put the configuration of the program next to the options of
+    a larger module system evaluation, such as the `enable` option of a NixOS
+    service.
+
+  `type`
+  : Module system type of the whole configuration. Declare an option of this
+    type to put the configuration of the program in a larger module system
+    evaluation that adds no options of its own.
+
+  `eval`
+  : Function that takes modules and returns the configuration of the
+    evaluation. Use this outside of a module system evaluation. The result
+    holds the options that the program declares, and `portable`.
+
+  `files`
+  : The `pkgs.generatedFiles` result that `portable.files` uses. Use it to build a
+    directory of a subset of the files.
+
+  # Examples
+  :::{.example}
+  ## `pkgs.configFiles` usage example
+
+  The inputs and the module are in `modules/generic/pkgs`:
+
+  ```nix
+  # modules/generic/pkgs/by-name/my/my-program/config-files.nix
+  {
+    name = "my-program";
+    moduleFiles = [ ./config-module.nix ];
+  }
+  ```
+
+  ```nix
+  # modules/generic/pkgs/by-name/my/my-program/config-module.nix
+  { formats }:
+
+  { lib, config, ... }:
+  let
+    format = formats.ini { };
+  in
+  {
+    options.settings = lib.mkOption {
+      type = format.type;
+      default = { };
+      description = "Configuration of my-program.";
+    };
+
+    config.portable.files."main.ini" = {
+      inherit format;
+      value = config.settings;
+    };
+  }
+  ```
+
+  The package exposes the result, and the file of the program:
+
+  ```nix
+  # pkgs/by-name/my/my-program/package.nix
+  { configFiles, path, stdenv }:
+  let
+    modules = path + "/modules/generic/pkgs/by-name/my/my-program";
+  in
+  stdenv.mkDerivation {
+    passthru.configFiles = configFiles (import (modules + "/config-files.nix"));
+    passthru.configModule = modules + "/config-module.nix";
+  }
+  ```
+
+  A NixOS module imports the inputs, puts the module next to its own options,
+  and takes the files from it:
+
+  ```nix
+  {
+    options.services.myProgram = lib.mkOption {
+      default = { };
+      description = "my-program, a program.";
+      type = lib.types.submoduleWith {
+        modules = [
+          (pkgs.configFiles (import ../../../../modules/generic/pkgs/by-name/my/my-program/config-files.nix)).module
+          { options.enable = lib.mkEnableOption "my-program"; }
+        ];
+      };
+    };
+
+    config = lib.mkIf config.services.myProgram.enable {
+      environment.etc."my-program".source = config.services.myProgram.portable.directory;
+    };
+  }
+  ```
+
+  A system that is not NixOS builds the same directory:
+
+  ```nix
+  (pkgs.my-program.configFiles.eval { settings.verbose = true; }).portable.directory
+  ```
+
+  A different call uses the file of the program with other inputs, for example
+  to add an option to every file. The file is not a module, thus give it to
+  `moduleFiles`, and not to `imports`:
+
+  ```nix
+  pkgs.configFiles {
+    name = "my-program";
+    moduleFiles = [ pkgs.my-program.configModule ];
+    extraFileModules = [
+      {
+        options.mode = lib.mkOption {
+          type = lib.types.str;
+          default = "0444";
+        };
+      }
+    ];
+  }
+  ```
+  :::
+*/
+{
+  name,
+  modules ? [ ],
+  moduleFiles ? [ ],
+  extraFileModules ? [ ],
+}:
+let
+  # Do not use `callPackage`. The sandbox that builds the option documentation
+  # does not have it, and it has no packages. Thus each attribute must stay
+  # unevaluated until a module uses it.
+  #
+  # The module system cannot see that two applied files are the same. `key`
+  # tells it.
+  applyModuleFile = file: {
+    key = toString file;
+    imports = [
+      (lib.modules.importApply file (
+        lib.mapAttrs (dependency: _: pkgs.${dependency}) (lib.functionArgs (import file))
+      ))
+    ];
+  };
+
+  files = pkgs.generatedFiles {
+    namePrefix = name;
+    extraModules = extraFileModules;
+  };
+
+  base =
+    { config, ... }:
+    {
+      # Plain options, and not one submodule option, so that other modules can
+      # declare more options in `portable`.
+      options.portable = {
+        files = lib.mkOption {
+          type = lib.types.attrsOf files.type;
+          default = { };
+          description = ''
+            Configuration files of the program. The modules of the program set
+            this from the options that they declare.
+          '';
+        };
+
+        entries = lib.mkOption {
+          type = lib.types.attrsOf lib.types.path;
+          readOnly = true;
+          description = ''
+            The `source` of each enabled file of `portable.files`, by its
+            `target`. Reading this builds nothing.
+          '';
+        };
+
+        directory = lib.mkOption {
+          type = lib.types.package;
+          readOnly = true;
+          description = ''
+            Directory that holds the files of `portable.files`, each at its own
+            `target`.
+          '';
+        };
+      };
+
+      config.portable = {
+        entries = files.toEntries config.portable.files;
+        directory = pkgs.linkFarm "${name}-config" config.portable.entries;
+      };
+    };
+in
+rec {
+  inherit files;
+
+  module = {
+    imports = [ base ] ++ modules ++ map applyModuleFile moduleFiles;
+  };
+
+  type = lib.types.submoduleWith {
+    modules = [ module ];
+  };
+
+  eval =
+    modules:
+    (lib.evalModules {
+      modules = [ module ] ++ lib.toList modules;
+    }).config;
+}
diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
index 162a7de010c0..1c29e3363d22 100644
--- a/pkgs/pkgs-lib/default.nix
+++ b/pkgs/pkgs-lib/default.nix
@@ -14,4 +14,10 @@
   generatedFiles = import ./generated-files.nix {
     inherit lib pkgs;
   };
+
+  # module system evaluation that maps the options of a program to its
+  # configuration files. It depends on pkgs to build the files
+  configFiles = import ./config-files.nix {
+    inherit lib pkgs;
+  };
 }
diff --git a/pkgs/pkgs-lib/tests/config-files-package.nix b/pkgs/pkgs-lib/tests/config-files-package.nix
new file mode 100644
index 000000000000..4491b816feda
--- /dev/null
+++ b/pkgs/pkgs-lib/tests/config-files-package.nix
@@ -0,0 +1,16 @@
+{ formats, hello }:
+
+{ lib, ... }:
+let
+  format = formats.ini { };
+in
+{
+  options.settings = lib.mkOption {
+    type = format.type;
+    default = { };
+  };
+  options.package = lib.mkOption {
+    type = lib.types.package;
+    default = hello;
+  };
+}
diff --git a/pkgs/pkgs-lib/tests/config-files-program.nix b/pkgs/pkgs-lib/tests/config-files-program.nix
new file mode 100644
index 000000000000..a7789bab4f99
--- /dev/null
+++ b/pkgs/pkgs-lib/tests/config-files-program.nix
@@ -0,0 +1,26 @@
+{ formats }:
+
+{ config, lib, ... }:
+let
+  format = formats.ini { };
+in
+{
+  options.settings = lib.mkOption {
+    type = lib.types.submodule { freeformType = format.type; };
+    default = { };
+  };
+  options.extraConfig = lib.mkOption {
+    type = lib.types.lines;
+    default = "";
+  };
+  config.portable.files = {
+    "main.ini" = {
+      inherit format;
+      value = config.settings;
+    };
+    "extra.conf" = {
+      enable = config.extraConfig != "";
+      text = config.extraConfig;
+    };
+  };
+}
diff --git a/pkgs/pkgs-lib/tests/config-files.nix b/pkgs/pkgs-lib/tests/config-files.nix
new file mode 100644
index 000000000000..0f03fce61ff3
--- /dev/null
+++ b/pkgs/pkgs-lib/tests/config-files.nix
@@ -0,0 +1,195 @@
+{ pkgs }:
+let
+  inherit (pkgs) lib;
+
+  demo = pkgs.configFiles {
+    name = "pkgs-lib-test";
+    moduleFiles = [ ./config-files-program.nix ];
+  };
+
+  extendedDemo = pkgs.configFiles {
+    name = "pkgs-lib-test";
+    moduleFiles = [ ./config-files-program.nix ];
+    extraFileModules = [
+      {
+        options.mode = lib.mkOption {
+          type = lib.types.str;
+          default = "0444";
+        };
+      }
+    ];
+  };
+
+  # The same file twice, which must evaluate once.
+  twice = pkgs.configFiles {
+    name = "pkgs-lib-test";
+    moduleFiles = [
+      ./config-files-program.nix
+      ./config-files-program.nix
+    ];
+  };
+
+  # The set of `nixos/lib/eval-cacheable-options.nix`, which has no packages.
+  sandboxPkgs = lib.fix (
+    self:
+    import ../. {
+      inherit lib;
+      pkgs = self;
+    }
+  );
+
+  withPackage =
+    configFiles:
+    (configFiles {
+      name = "pkgs-lib-test";
+      moduleFiles = [ ./config-files-package.nix ];
+    }).eval
+      { };
+
+  settings = {
+    settings.main.verbose = true;
+  };
+
+  standalone = demo.eval settings;
+
+  # The same modules, in an evaluation that holds more than the program, as
+  # NixOS does.
+  embedded =
+    (lib.evalModules {
+      modules = [
+        {
+          options.program = lib.mkOption {
+            type = lib.types.submoduleWith {
+              modules = [
+                demo.module
+                { options.enable = lib.mkEnableOption "the program"; }
+              ];
+            };
+            default = { };
+          };
+        }
+        {
+          program = settings // {
+            enable = true;
+          };
+        }
+      ];
+    }).config.program;
+
+  # A module that declares an option in `portable` next to the options of
+  # `configFiles`, as a module that writes a command line does. Such a module
+  # can read its own option from `options`.
+  withArgv = lib.evalModules {
+    modules = [
+      demo.module
+      settings
+      (
+        { config, lib, ... }:
+        {
+          options.portable.argv = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+          };
+
+          config.portable.argv = [
+            "--config"
+            "${config.portable.directory}/main.ini"
+          ];
+        }
+      )
+    ];
+  };
+
+  extended = extendedDemo.eval (
+    settings
+    // {
+      portable.files."main.ini".mode = "0600";
+    }
+  );
+
+  # Throw for every check that fails, otherwise build an empty derivation.
+  checkAll =
+    name: checks:
+    pkgs.runCommand name { } (
+      lib.foldl' (
+        script: check: lib.throwIfNot check.ok "${name}: ${check.msg}" script
+      ) "touch $out\n" checks
+    );
+in
+{
+  attributes = checkAll "pkgs-lib-config-files-attributes" [
+    {
+      ok = standalone.portable.files."main.ini".source == embedded.portable.files."main.ini".source;
+      msg = "a standalone evaluation and an embedded one build different files";
+    }
+    {
+      ok = standalone.portable.directory == embedded.portable.directory;
+      msg = "a standalone evaluation and an embedded one build different directories";
+    }
+    {
+      ok = embedded.enable;
+      msg = "an option next to `module` loses its definition";
+    }
+    {
+      ok = !standalone.portable.files."extra.conf".enable;
+      msg = "a file that the program turns off stays on";
+    }
+    {
+      ok =
+        standalone.portable.entries == {
+          "main.ini" = standalone.portable.files."main.ini".source;
+        };
+      msg = "`portable.entries` does not hold exactly the enabled files";
+    }
+    {
+      ok = standalone.portable.directory.entries == standalone.portable.entries;
+      msg = "the directory does not give `portable.entries` as `entries`";
+    }
+    {
+      ok = extended.portable.files."main.ini".mode == "0600";
+      msg = "an option of `extraFileModules` does not reach the files";
+    }
+    {
+      ok =
+        withArgv.options.portable.argv.value == [
+          "--config"
+          "${standalone.portable.directory}/main.ini"
+        ];
+      msg = "a module cannot declare an option in `portable`";
+    }
+    {
+      ok = (twice.eval settings).portable.directory == standalone.portable.directory;
+      msg = "a file in `moduleFiles` that occurs twice does not evaluate once";
+    }
+    {
+      ok = (withPackage pkgs.configFiles).package == pkgs.hello;
+      msg = "a file in `moduleFiles` does not get its argument from `pkgs`";
+    }
+    {
+      ok = (withPackage sandboxPkgs.configFiles).settings == { };
+      msg = "a set without packages cannot evaluate a file that needs a package";
+    }
+    {
+      ok = !withArgv._module.args ? pkgs;
+      msg = "the module gives `pkgs` to the modules next to it";
+    }
+    {
+      ok = lib.hasSuffix "-pkgs-lib-test-config" standalone.portable.directory;
+      msg = "the directory does not take its name from `name`";
+    }
+  ];
+
+  directory =
+    pkgs.runCommand "pkgs-lib-config-files-directory" { dir = standalone.portable.directory; }
+      ''
+            fail() {
+              echo "$1"
+              find "$dir/" | sort
+              exit 1
+            }
+
+            [ "$(cat "$dir/main.ini")" = "[main]
+        verbose=true" ] || fail "the directory leaves out a file that the program sets"
+            [ ! -e "$dir/extra.conf" ] || fail "the directory holds a file that the program turns off"
+            touch "$out"
+      '';
+}
diff --git a/pkgs/pkgs-lib/tests/default.nix b/pkgs/pkgs-lib/tests/default.nix
index 30c46a4dcf34..71aec351e2bd 100644
--- a/pkgs/pkgs-lib/tests/default.nix
+++ b/pkgs/pkgs-lib/tests/default.nix
@@ -23,6 +23,7 @@ let
   structured = {
     formats = import ./formats.nix { inherit pkgs; };
     generated-files = recurseIntoAttrs (import ./generated-files.nix { inherit pkgs; });
+    config-files = recurseIntoAttrs (import ./config-files.nix { inherit pkgs; });
     java-properties = recurseIntoAttrs {
       jdk11 = pkgs.callPackage ../formats/java-properties/test { jdk = pkgs.jdk11_headless; };
       jdk17 = pkgs.callPackage ../formats/java-properties/test { jdk = pkgs.jdk17_headless; };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bc03bd20e26..2edd287482c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -936,6 +936,7 @@ with pkgs;
     })
     formats
     generatedFiles
+    configFiles
     ;
 
   testers = callPackage ../build-support/testers { };
