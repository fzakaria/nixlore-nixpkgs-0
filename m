From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] pkgs.generatedFiles: init
Date: Fri, 23 Oct 2026 14:13:10 +0000
Message-ID: <577887.patch.28c49e673143@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/28c49e67314300ae4c28f78effc80b16c50c77e9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.generatedFiles` gives a module system type for a file that Nix generates, and
a builder that collects a set of such files into one directory.

An option of the type holds the content of the file, and the store path
that holds it. It does not hold the location where the file is installed,
because the consumer of the option decides that location. A bare path is
also a valid definition, thus an option of this type is a drop-in
replacement for an option of type `path`.

Options that hold a set of generated files each declare their own
`enable`/`text`/`source` submodule, and each repeats the lines that make
`source` from `text` with `writeText`. Each module then also repeats the
`linkFarm` that makes a directory from the set. `toDirectory` does that
assembly, and it honors `enable` and `target`. `toEntries` gives the same
links as an attribute set from `target` to `source`, so that a module can read
the files and not build a directory.

Give `extraModules` to add options to a file. `environment.etc` uses this
for `mode`, `uid`, `gid`, `user` and `group`, which apply to installation
and not to generation.

Give `format`, a value of `pkgs.formats`, and `value`, and `source` becomes the store path that
`format.generate` writes from `value`. The file gives its own name to that
store path, thus a module does not write the name of the file a second time.

`pkgs.generatedFiles` belongs in `pkgs-lib`, and not in `lib/types.nix`, because it
needs `pkgs` to build the file. This is the same reason that `pkgs.formats`
is in `pkgs-lib`. The two are complementary: `pkgs.formats` makes content
from settings, and `pkgs.generatedFiles` makes files, and a directory, from content.

https://github.com/NixOS/nixpkgs/issues/564656

Assisted-by: Claude:claude-fable-5-1
---
 pkgs/pkgs-lib/default.nix               |   6 +
 pkgs/pkgs-lib/generated-files.nix       | 218 ++++++++++++++++++++
 pkgs/pkgs-lib/tests/default.nix         |   1 +
 pkgs/pkgs-lib/tests/generated-files.nix | 253 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |   1 +
 5 files changed, 479 insertions(+)
 create mode 100644 pkgs/pkgs-lib/generated-files.nix
 create mode 100644 pkgs/pkgs-lib/tests/generated-files.nix

diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
index 3aa2faa88c3c..162a7de010c0 100644
--- a/pkgs/pkgs-lib/default.nix
+++ b/pkgs/pkgs-lib/default.nix
@@ -8,4 +8,10 @@
   formats = import ./formats.nix {
     inherit lib pkgs;
   };
+
+  # module system type and builder for generated files. These do not fit in
+  # lib/types.nix, because they depend on pkgs to build the files
+  generatedFiles = import ./generated-files.nix {
+    inherit lib pkgs;
+  };
 }
diff --git a/pkgs/pkgs-lib/generated-files.nix b/pkgs/pkgs-lib/generated-files.nix
new file mode 100644
index 000000000000..e1ddd4222d2d
--- /dev/null
+++ b/pkgs/pkgs-lib/generated-files.nix
@@ -0,0 +1,218 @@
+# Tests in: ./tests/generated-files.nix
+{ lib, pkgs }:
+
+/**
+  A module system type for a file that Nix generates, and a builder that
+  collects a set of such files into one directory.
+
+  An option of this type holds the content of the file, and the store path
+  that holds it. It does not hold the location where the file is installed.
+  The consumer of the option decides that location. Thus this type is usable
+  for `/etc` files, for files in a wrapper, and for files in a container
+  image.
+
+  Give the content as `text`, and `source` becomes a store path with that
+  content. Give a `format` of `pkgs.formats` and a `value`, and `source`
+  becomes the store path that `format.generate` writes from `value`. The file
+  gives its own name to that store path, thus a module does not write the
+  name of the file again. Give `source` directly to use a file that already exists. A bare
+  path is also a valid definition, and is the same as `{ source = <path>; }`.
+  An option of this type is thus a drop-in replacement for an option of type
+  `path`.
+
+  Use `extraModules` to add options to the file, for example a file mode.
+
+  # Inputs
+
+  `namePrefix`
+  : Prefix for the name of the derivation that `source` defaults to. Use a
+    prefix that identifies the option, because the store path name is the
+    only clue in a build log.
+
+  `extraModules`
+  : Modules to add to the file. Use these to declare more options, for
+    example the mode of the installed file. A module is able to read `name`,
+    the attribute name of the file.
+
+  # Type
+
+  ```
+  generatedFiles :: {
+    namePrefix :: String,
+    extraModules :: [ Module ],
+  } -> {
+    type :: Type,
+    toEntries :: AttrsOf File -> AttrsOf Path,
+    toDirectory :: String -> AttrsOf File -> Derivation,
+  }
+  ```
+
+  # Outputs
+
+  `type`
+  : The module system type of one file.
+
+  `toEntries`
+  : Function that takes a set of files, and returns an attribute set from the
+    `target` to the `source` of each file. It leaves out the files that
+    `enable` is `false` for. It builds nothing, thus use it to read the files
+    without the cost of a directory.
+
+  `toDirectory`
+  : Function that takes a derivation name and a set of files, and returns a
+    directory that holds the files at the paths that `toEntries` gives. The
+    directory also gives the result of `toEntries` as `passthru.entries`.
+
+  # Examples
+  :::{.example}
+  ## `pkgs.generatedFiles` usage example
+
+  ```nix
+  let
+    settingsFiles = pkgs.generatedFiles {
+      namePrefix = "my-program";
+    };
+  in
+  {
+    options.myProgram.settingsFiles = lib.mkOption {
+      type = lib.types.attrsOf settingsFiles.type;
+      default = { };
+    };
+
+    config.environment.etc."my-program".source =
+      settingsFiles.toDirectory "my-program-config" config.myProgram.settingsFiles;
+  }
+  ```
+
+  ```nix
+  myProgram.settingsFiles."conf.d/main.ini".text = "verbose = true";
+  ```
+
+  The file is then available as
+  `config.myProgram.settingsFiles."conf.d/main.ini".source`, and at
+  {file}`/etc/my-program/conf.d/main.ini`.
+  :::
+
+  :::{.example}
+  ## `pkgs.generatedFiles` extension example
+
+  ```nix
+  pkgs.generatedFiles {
+    namePrefix = "my-program";
+    extraModules = [
+      {
+        options.mode = lib.mkOption {
+          type = lib.types.str;
+          default = "0444";
+          description = "Mode of the installed file.";
+        };
+      }
+    ];
+  }
+  ```
+  :::
+*/
+{
+  namePrefix ? "file",
+  extraModules ? [ ],
+}:
+rec {
+  type = lib.types.coercedTo lib.types.path (source: { inherit source; }) (
+    lib.types.submodule (
+      [
+        (
+          {
+            name,
+            config,
+            options,
+            ...
+          }:
+          {
+            options = {
+              enable = lib.mkOption {
+                type = lib.types.bool;
+                default = true;
+                description = ''
+                  Whether to generate this file.
+                  Set this to `false` to disable one file of a set.
+                '';
+              };
+
+              target = lib.mkOption {
+                type = lib.types.str;
+                description = ''
+                  Name of the file, relative to the directory that holds the
+                  files. Defaults to the attribute name.
+
+                  The name is able to contain `/`, to put the file in a
+                  subdirectory.
+                '';
+              };
+
+              text = lib.mkOption {
+                type = lib.types.nullOr lib.types.lines;
+                default = null;
+                description = ''
+                  Content of the file. If this is not `null`, `source` defaults
+                  to a store path with this content.
+                '';
+              };
+
+              format = lib.mkOption {
+                type = lib.types.nullOr (lib.types.lazyAttrsOf lib.types.raw);
+                default = null;
+                example = lib.literalExpression "pkgs.formats.yaml { }";
+                description = ''
+                  Format of the file, a value of `pkgs.formats`. If this is not
+                  `null`, `source` defaults to the store path that
+                  `format.generate` writes from `value`.
+                '';
+              };
+
+              value = lib.mkOption {
+                type = lib.types.raw;
+                description = ''
+                  Value to write in the file with `format`.
+                '';
+              };
+
+              source = lib.mkOption {
+                type = lib.types.path;
+                description = ''
+                  Path of the file that holds the content. Nix copies a path
+                  value, such as `./foo.conf`, into the store. Nix does not
+                  copy a string with an absolute path, such as
+                  `"/run/secrets/foo"`, so the file can be outside the store.
+                  That file must exist at run time.
+                '';
+              };
+            };
+
+            config = {
+              target = lib.mkDefault name;
+              source =
+                let
+                  name' = namePrefix + "-" + lib.replaceStrings [ "/" ] [ "-" ] name;
+                in
+                lib.mkMerge [
+                  (lib.mkIf (config.text != null) (lib.mkDerivedConfig options.text (pkgs.writeText name')))
+                  (lib.mkIf (config.format != null) (
+                    lib.mkDerivedConfig options.value (config.format.generate name')
+                  ))
+                ];
+            };
+          }
+        )
+      ]
+      ++ extraModules
+    )
+  );
+
+  toEntries =
+    files:
+    lib.mapAttrs' (_name: file: lib.nameValuePair file.target file.source) (
+      lib.filterAttrs (_name: file: file.enable) files
+    );
+
+  toDirectory = name: files: pkgs.linkFarm name (toEntries files);
+}
diff --git a/pkgs/pkgs-lib/tests/default.nix b/pkgs/pkgs-lib/tests/default.nix
index 5b8bc99e992d..30c46a4dcf34 100644
--- a/pkgs/pkgs-lib/tests/default.nix
+++ b/pkgs/pkgs-lib/tests/default.nix
@@ -22,6 +22,7 @@ let
 
   structured = {
     formats = import ./formats.nix { inherit pkgs; };
+    generated-files = recurseIntoAttrs (import ./generated-files.nix { inherit pkgs; });
     java-properties = recurseIntoAttrs {
       jdk11 = pkgs.callPackage ../formats/java-properties/test { jdk = pkgs.jdk11_headless; };
       jdk17 = pkgs.callPackage ../formats/java-properties/test { jdk = pkgs.jdk17_headless; };
diff --git a/pkgs/pkgs-lib/tests/generated-files.nix b/pkgs/pkgs-lib/tests/generated-files.nix
new file mode 100644
index 000000000000..3116329c3c7c
--- /dev/null
+++ b/pkgs/pkgs-lib/tests/generated-files.nix
@@ -0,0 +1,253 @@
+{ pkgs }:
+let
+  inherit (pkgs) lib;
+
+  files = pkgs.generatedFiles { namePrefix = "pkgs-lib-test"; };
+
+  # Evaluate `defs` as an `attrsOf type` option, and return the resulting
+  # config.
+  evalAs =
+    type: defs:
+    (lib.evalModules {
+      modules = [
+        {
+          options.files = lib.mkOption {
+            type = lib.types.attrsOf type;
+            default = { };
+          };
+        }
+        { files = defs; }
+      ];
+    }).config.files;
+
+  eval = evalAs files.type;
+
+  # Throw for every check that fails, otherwise build an empty derivation.
+  checkAll =
+    name: checks:
+    pkgs.runCommand name { } (
+      lib.foldl' (
+        script: check: lib.throwIfNot check.ok "${name}: ${check.msg}" script
+      ) "touch $out\n" checks
+    );
+
+  # Compare the content of a `source` against the content of the file
+  # `expected`. The comparison occurs at build time, thus the evaluation does
+  # not build `expected`.
+  checkFile =
+    name: source: expected:
+    pkgs.runCommand name
+      {
+        inherit expected source;
+      }
+      ''
+        if diff -u "$expected" "$source"; then
+          touch "$out"
+        else
+          echo
+          echo "The file holds different content than expected; diff above."
+          exit 1
+        fi
+      '';
+
+  # Compare the content of a `source` against the expected text.
+  checkContent =
+    name: source: expected:
+    checkFile name source (pkgs.writeText "${name}-expected" expected);
+
+  derived = eval {
+    "hello.conf".text = "greeting = hello\n";
+    "conf.d/main.ini".text = "verbose = true\n";
+  };
+
+  # The file gives its own name to the store path that the format writes.
+  formatted = eval {
+    "conf.d/main.json" = {
+      format = pkgs.formats.json { };
+      value.verbose = true;
+    };
+  };
+
+  explicit = eval {
+    "preexisting.conf".source = pkgs.writeText "some-other-name" "already = built\n";
+  };
+
+  # A bare path is the same as `{ source = <path>; }`, so that an option of
+  # this type replaces an option of type `path`.
+  coerced = eval {
+    "coerced.conf" = pkgs.writeText "coerced-source" "coerced = true\n";
+  };
+
+  renamed = eval {
+    "attribute-name".target = "other-name";
+  };
+
+  disabled = eval {
+    "off.conf" = {
+      enable = false;
+      text = "";
+    };
+  };
+
+  extendedFiles = pkgs.generatedFiles {
+    namePrefix = "pkgs-lib-test";
+    extraModules = [
+      {
+        options.mode = lib.mkOption {
+          type = lib.types.str;
+          default = "0444";
+          description = "Mode of the installed file.";
+        };
+      }
+    ];
+  };
+
+  extended = evalAs extendedFiles.type {
+    "extended.conf" = {
+      text = "extended = true\n";
+      mode = "0600";
+    };
+    "default-mode.conf".text = "";
+  };
+
+  directoryFiles = eval {
+    "kept.conf".text = "kept = true\n";
+    "nested/deep.conf".text = "deep = true\n";
+    "renamed.conf" = {
+      target = "under/other-name.conf";
+      text = "renamed = true\n";
+    };
+    "dropped.conf" = {
+      enable = false;
+      text = "dropped = true\n";
+    };
+    # A string outside the store stays a string, so the link resolves at run time.
+    "secret.conf".source = "/run/secrets/secret.conf";
+  };
+
+  entries = files.toEntries directoryFiles;
+
+  directory = files.toDirectory "pkgs-lib-test-directory" directoryFiles;
+in
+{
+  derived-text =
+    checkContent "pkgs-lib-files-derived-text" derived."hello.conf".source
+      "greeting = hello\n";
+
+  derived-text-in-subdirectory =
+    checkContent "pkgs-lib-files-derived-text-in-subdirectory" derived."conf.d/main.ini".source
+      "verbose = true\n";
+
+  derived-format = checkFile "pkgs-lib-files-derived-format" formatted."conf.d/main.json".source (
+    (pkgs.formats.json { }).generate "expected.json" { verbose = true; }
+  );
+
+  explicit-source =
+    checkContent "pkgs-lib-files-explicit-source" explicit."preexisting.conf".source
+      "already = built\n";
+
+  coerced-path =
+    checkContent "pkgs-lib-files-coerced-path" coerced."coerced.conf".source
+      "coerced = true\n";
+
+  extended-text =
+    checkContent "pkgs-lib-files-extended-text" extended."extended.conf".source
+      "extended = true\n";
+
+  attributes = checkAll "pkgs-lib-files-attributes" [
+    {
+      ok = derived."hello.conf".target == "hello.conf";
+      msg = "`target` does not default to the attribute name";
+    }
+    {
+      ok = derived."conf.d/main.ini".target == "conf.d/main.ini";
+      msg = "`target` drops the subdirectory of the attribute name";
+    }
+    {
+      ok = renamed."attribute-name".target == "other-name";
+      msg = "an explicit `target` does not replace the attribute name";
+    }
+    {
+      ok = derived."hello.conf".enable;
+      msg = "`enable` does not default to `true`";
+    }
+    {
+      ok = !disabled."off.conf".enable;
+      msg = "`enable` keeps its default against an explicit `false`";
+    }
+    {
+      ok = coerced."coerced.conf".enable && coerced."coerced.conf".target == "coerced.conf";
+      msg = "a bare path does not get the defaults of the other options";
+    }
+    {
+      # The name of the derivation is the only clue about a file in a build
+      # log, so it holds the prefix and the full attribute name.
+      ok = lib.hasSuffix "-pkgs-lib-test-conf.d-main.ini" derived."conf.d/main.ini".source;
+      msg = "the derivation name does not replace `/` in the attribute name";
+    }
+    {
+      ok = lib.hasSuffix "-pkgs-lib-test-conf.d-main.json" formatted."conf.d/main.json".source;
+      msg = "the derivation name of a `format` file does not hold the attribute name";
+    }
+    {
+      ok = lib.hasSuffix "-some-other-name" explicit."preexisting.conf".source;
+      msg = "an explicit `source` does not keep its own derivation name";
+    }
+  ];
+
+  entries = checkAll "pkgs-lib-files-entries" [
+    {
+      ok =
+        lib.attrNames entries == [
+          "kept.conf"
+          "nested/deep.conf"
+          "secret.conf"
+          "under/other-name.conf"
+        ];
+      msg = "`toEntries` does not key the enabled files by `target`";
+    }
+    {
+      ok = entries."secret.conf" == "/run/secrets/secret.conf";
+      msg = "`toEntries` changes a source outside the store";
+    }
+    {
+      ok = directory.entries == entries;
+      msg = "`toDirectory` does not give the result of `toEntries` as `entries`";
+    }
+  ];
+
+  extended-attributes = checkAll "pkgs-lib-files-extended-attributes" [
+    {
+      ok = extended."extended.conf".mode == "0600";
+      msg = "an option of `extraModules` does not hold its definition";
+    }
+    {
+      ok = extended."default-mode.conf".mode == "0444";
+      msg = "an option of `extraModules` does not hold its default";
+    }
+    {
+      ok = extended."extended.conf".target == "extended.conf";
+      msg = "`extraModules` removes the default of `target`";
+    }
+    {
+      ok = lib.hasSuffix "-pkgs-lib-test-default-mode.conf" extended."default-mode.conf".source;
+      msg = "`extraModules` removes the derived `source`";
+    }
+  ];
+
+  to-directory = pkgs.runCommand "pkgs-lib-files-to-directory" { dir = directory; } ''
+    fail() {
+      echo "$1"
+      find "$dir/" | sort
+      exit 1
+    }
+
+    [ "$(cat "$dir/kept.conf")" = "kept = true" ] || fail "toDirectory leaves out an enabled file"
+    [ "$(cat "$dir/nested/deep.conf")" = "deep = true" ] || fail "toDirectory flattens a nested target"
+    [ "$(cat "$dir/under/other-name.conf")" = "renamed = true" ] || fail "toDirectory ignores target"
+    [ ! -e "$dir/dropped.conf" ] || fail "toDirectory keeps a disabled file"
+    [ "$(readlink "$dir/secret.conf")" = /run/secrets/secret.conf ] || fail "toDirectory changes a source outside the store"
+
+    touch "$out"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bc848c86c37..0bc03bd20e26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -935,6 +935,7 @@ with pkgs;
       inherit pkgs;
     })
     formats
+    generatedFiles
     ;
 
   testers = callPackage ../build-support/testers { };
