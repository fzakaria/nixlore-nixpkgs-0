From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake: split into multiple files using module system
Date: Tue, 05 Aug 2025 13:47:01 +0000
Message-ID: <431169.patch.80f17b5dca42@nixpkgs.nixlore.dev>
In-Reply-To: <431169@nixpkgs.nixlore.dev>
References: <431169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431169/commits/80f17b5dca42ea941143edbf8bf9b52afdbef76f
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/flake-module.nix            |  10 ++
 flake.nix                       | 275 ++++----------------------------
 flake/checks.nix                |  16 ++
 flake/dev-shell.nix             |  31 ++++
 flake/formatter.nix             |  33 ++++
 flake/outputs.nix               |   6 +
 flake/per-system.nix            |  46 ++++++
 flake/systems.nix               |   7 +
 lib/flake-module.nix            |  24 +++
 nixos/flake-module.nix          | 149 +++++++++++++++++
 pkgs/top-level/flake-module.nix |  66 ++++++++
 11 files changed, 417 insertions(+), 246 deletions(-)
 create mode 100644 doc/flake-module.nix
 create mode 100644 flake/checks.nix
 create mode 100644 flake/dev-shell.nix
 create mode 100644 flake/formatter.nix
 create mode 100644 flake/outputs.nix
 create mode 100644 flake/per-system.nix
 create mode 100644 flake/systems.nix
 create mode 100644 lib/flake-module.nix
 create mode 100644 nixos/flake-module.nix
 create mode 100644 pkgs/top-level/flake-module.nix

diff --git a/doc/flake-module.nix b/doc/flake-module.nix
new file mode 100644
index 000000000000..abaaef7b631d
--- /dev/null
+++ b/doc/flake-module.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  config,
+  ...
+}:
+{
+  outputs.htmlDocs.nixpkgsManual = lib.flip lib.mapAttrs config.perSystem.applied.jobs (
+    _: jobSet: jobSet.manual
+  );
+}
diff --git a/flake.nix b/flake.nix
index 3d01030806fb..6f6e292e0191 100644
--- a/flake.nix
+++ b/flake.nix
@@ -6,251 +6,34 @@
   outputs =
     { self }:
     let
-      libVersionInfoOverlay = import ./lib/flake-version-info.nix self;
-      lib = (import ./lib).extend libVersionInfoOverlay;
-
-      forAllSystems = lib.genAttrs lib.systems.flakeExposed;
-
-      jobs = forAllSystems (
-        system:
-        import ./pkgs/top-level/release.nix {
-          nixpkgs = self;
-          inherit system;
-        }
-      );
-    in
-    {
-      /**
-        `nixpkgs.lib` is a combination of the [Nixpkgs library](https://nixos.org/manual/nixpkgs/unstable/#id-1.4), and other attributes
-        that are _not_ part of the Nixpkgs library, but part of the Nixpkgs flake:
-
-        - `lib.nixosSystem` for creating a NixOS system configuration
-
-        - `lib.nixos` for other NixOS-provided functionality, such as [`runTest`](https://nixos.org/manual/nixos/unstable/#sec-call-nixos-test-outside-nixos)
-      */
-      # DON'T USE lib.extend TO ADD NEW FUNCTIONALITY.
-      # THIS WAS A MISTAKE. See the warning in lib/default.nix.
-      lib = lib.extend (
-        final: prev: {
-
-          /**
-            Other NixOS-provided functionality, such as [`runTest`](https://nixos.org/manual/nixos/unstable/#sec-call-nixos-test-outside-nixos).
-            See also `lib.nixosSystem`.
-          */
-          nixos = import ./nixos/lib { lib = final; };
-
-          /**
-            Create a NixOS system configuration.
-
-            Example:
-
-                lib.nixosSystem {
-                  modules = [ ./configuration.nix ];
-                }
-
-            Inputs:
-
-            - `modules` (list of paths or inline modules): The NixOS modules to include in the system configuration.
-
-            - `specialArgs` (attribute set): Extra arguments to pass to all modules, that are available in `imports` but can not be extended or overridden by the `modules`.
-
-            - `modulesLocation` (path): A default location for modules that aren't passed by path, used for error messages.
-
-            Legacy inputs:
-
-            - `system`: Legacy alias for `nixpkgs.hostPlatform`, but this is already set in the generated `hardware-configuration.nix`, included by `configuration.nix`.
-            - `pkgs`: Legacy alias for `nixpkgs.pkgs`; use `nixpkgs.pkgs` and `nixosModules.readOnlyPkgs` instead.
-          */
-          nixosSystem =
-            args:
-            import ./nixos/lib/eval-config.nix (
-              {
-                lib = final;
-                # Allow system to be set modularly in nixpkgs.system.
-                # We set it to null, to remove the "legacy" entrypoint's
-                # non-hermetic default.
-                system = null;
-
-                modules = args.modules ++ [
-                  # This module is injected here since it exposes the nixpkgs self-path in as
-                  # constrained of contexts as possible to avoid more things depending on it and
-                  # introducing unnecessary potential fragility to changes in flakes itself.
-                  #
-                  # See: failed attempt to make pkgs.path not copy when using flakes:
-                  # https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1023287913
-                  (
-                    {
-                      config,
-                      pkgs,
-                      lib,
-                      ...
-                    }:
-                    {
-                      config.nixpkgs.flake.source = self.outPath;
-                    }
-                  )
-                ];
-              }
-              // builtins.removeAttrs args [ "modules" ]
-            );
-        }
-      );
-
-      checks = forAllSystems (
-        system:
-        { }
-        //
-          lib.optionalAttrs
-            (
-              # Exclude x86_64-freebsd because "Failed to evaluate rustc-wrapper-1.85.0: «broken»: is marked as broken"
-              system != "x86_64-freebsd"
-            )
-            {
-              tarball = jobs.${system}.tarball;
-            }
-        //
-          lib.optionalAttrs
-            (
-              self.legacyPackages.${system}.stdenv.hostPlatform.isLinux
-              # Exclude power64 due to "libressl is not available on the requested hostPlatform" with hostPlatform being power64
-              && !self.legacyPackages.${system}.targetPlatform.isPower64
-              # Exclude armv6l-linux because "cannot bootstrap GHC on this platform ('armv6l-linux' with libc 'defaultLibc')"
-              && system != "armv6l-linux"
-              # Exclude riscv64-linux because "cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')"
-              && system != "riscv64-linux"
-            )
-            {
-              # Test that ensures that the nixosSystem function can accept a lib argument
-              # Note: prefer not to extend or modify `lib`, especially if you want to share reusable modules
-              #       alternatives include: `import` a file, or put a custom library in an option or in `_module.args.<libname>`
-              nixosSystemAcceptsLib =
-                (self.lib.nixosSystem {
-                  pkgs = self.legacyPackages.${system};
-                  lib = self.lib.extend (
-                    final: prev: {
-                      ifThisFunctionIsMissingTheTestFails = final.id;
-                    }
-                  );
-                  modules = [
-                    ./nixos/modules/profiles/minimal.nix
-                    (
-                      { lib, ... }:
-                      lib.ifThisFunctionIsMissingTheTestFails {
-                        # Define a minimal config without eval warnings
-                        nixpkgs.hostPlatform = "x86_64-linux";
-                        boot.loader.grub.enable = false;
-                        fileSystems."/".device = "nodev";
-                        # See https://search.nixos.org/options?show=system.stateVersion&query=stateversion
-                        system.stateVersion = lib.trivial.release; # DON'T do this in real configs!
-                      }
-                    )
-                  ];
-                }).config.system.build.toplevel;
-            }
-      );
-
-      htmlDocs = {
-        nixpkgsManual = builtins.mapAttrs (_: jobSet: jobSet.manual) jobs;
-        nixosManual =
-          (import ./nixos/release-small.nix {
-            nixpkgs = self;
-          }).nixos.manual;
+      lib = import ./lib;
+
+      flake = lib.evalModules {
+        specialArgs = {
+          inherit self;
+
+          mkPerSystemOption = import ./flake/per-system.nix {
+            inherit lib;
+            return = "mkPerSystemOption";
+          };
+        };
+
+        modules = [
+          ./doc/flake-module.nix
+          ./flake/checks.nix
+          ./flake/dev-shell.nix
+          ./flake/formatter.nix
+          ./flake/outputs.nix
+          ./flake/systems.nix
+          ./lib/flake-module.nix
+          ./nixos/flake-module.nix
+          ./pkgs/top-level/flake-module.nix
+          (lib.modules.importApply ./flake/per-system.nix {
+            inherit lib;
+            return = "module";
+          })
+        ];
       };
-
-      devShells = forAllSystems (
-        system:
-        { }
-        //
-          lib.optionalAttrs
-            (
-              # Exclude armv6l-linux because "Package ‘ghc-9.6.6’ in .../pkgs/development/compilers/ghc/common-hadrian.nix:579 is not available on the requested hostPlatform"
-              system != "armv6l-linux"
-              # Exclude riscv64-linux because "Package ‘ghc-9.6.6’ in .../pkgs/development/compilers/ghc/common-hadrian.nix:579 is not available on the requested hostPlatform"
-              && system != "riscv64-linux"
-              # Exclude x86_64-freebsd because "Package ‘ghc-9.6.6’ in .../pkgs/development/compilers/ghc/common-hadrian.nix:579 is not available on the requested hostPlatform"
-              && system != "x86_64-freebsd"
-            )
-            {
-              /**
-                A shell to get tooling for Nixpkgs development. See nixpkgs/shell.nix.
-              */
-              default = import ./shell.nix { inherit system; };
-            }
-      );
-
-      formatter = lib.filterAttrs (
-        system: _:
-        # Exclude armv6l-linux because "cannot bootstrap GHC on this platform ('armv6l-linux' with libc 'defaultLibc')"
-        system != "armv6l-linux"
-        # Exclude riscv64-linux because "cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')"
-        && system != "riscv64-linux"
-        # Exclude x86_64-freebsd because "Package ‘go-1.22.12-freebsd-amd64-bootstrap’ in /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/pkgs/development/compilers/go/binary.nix:50 is not available on the requested hostPlatform"
-        && system != "x86_64-freebsd"
-      ) (forAllSystems (system: (import ./ci { inherit system; }).fmt.pkg));
-
-      /**
-        A nested structure of [packages](https://nix.dev/manual/nix/latest/glossary#package-attribute-set) and other values.
-
-        The "legacy" in `legacyPackages` doesn't imply that the packages exposed
-        through this attribute are "legacy" packages. Instead, `legacyPackages`
-        is used here as a substitute attribute name for `packages`. The problem
-        with `packages` is that it makes operations like `nix flake show
-        nixpkgs` unusably slow due to the sheer number of packages the Nix CLI
-        needs to evaluate. But when the Nix CLI sees a `legacyPackages`
-        attribute it displays `omitted` instead of evaluating all packages,
-        which keeps `nix flake show` on Nixpkgs reasonably fast, though less
-        information rich.
-
-        The reason why finding the tree structure of `legacyPackages` is slow,
-        is that for each attribute in the tree, it is necessary to check whether
-        the attribute value is a package or a package set that needs further
-        evaluation. Evaluating the attribute value tends to require a significant
-        amount of computation, even considering lazy evaluation.
-      */
-      legacyPackages = forAllSystems (
-        system:
-        (import ./. {
-          inherit system;
-          overlays = import ./pkgs/top-level/impure-overlays.nix ++ [
-            (final: prev: {
-              lib = prev.lib.extend libVersionInfoOverlay;
-            })
-          ];
-        })
-      );
-
-      /**
-        Optional modules that can be imported into a NixOS configuration.
-
-        Example:
-
-            # flake.nix
-            outputs = { nixpkgs, ... }: {
-              nixosConfigurations = {
-                foo = nixpkgs.lib.nixosSystem {
-                  modules = [
-                    ./foo/configuration.nix
-                    nixpkgs.nixosModules.notDetected
-                  ];
-                };
-              };
-            };
-      */
-      nixosModules = {
-        notDetected = ./nixos/modules/installer/scan/not-detected.nix;
-
-        /**
-          Make the `nixpkgs.*` configuration read-only. Guarantees that `pkgs`
-          is the way you initialize it.
-
-          Example:
-
-              {
-                imports = [ nixpkgs.nixosModules.readOnlyPkgs ];
-                nixpkgs.pkgs = nixpkgs.legacyPackages.x86_64-linux;
-              }
-        */
-        readOnlyPkgs = ./nixos/modules/misc/nixpkgs/read-only.nix;
-      };
-    };
+    in
+    flake.config.outputs;
 }
diff --git a/flake/checks.nix b/flake/checks.nix
new file mode 100644
index 000000000000..021113e04a51
--- /dev/null
+++ b/flake/checks.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  mkPerSystemOption,
+  config,
+  ...
+}:
+{
+  imports = [
+    (mkPerSystemOption {
+      name = "checks";
+      type = lib.types.lazyAttrsOf lib.types.package;
+    })
+  ];
+
+  outputs = { inherit (config.perSystem.applied) checks; };
+}
diff --git a/flake/dev-shell.nix b/flake/dev-shell.nix
new file mode 100644
index 000000000000..ade3684aeaee
--- /dev/null
+++ b/flake/dev-shell.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  mkPerSystemOption,
+  config,
+  ...
+}:
+{
+  imports = [
+    (mkPerSystemOption {
+      name = "devShells";
+      type = lib.types.lazyAttrsOf lib.types.package;
+    })
+  ];
+
+  perSystem.module =
+    { system, ... }:
+    lib.mkIf
+      (
+        # Because "Package ‘ghc-9.6.6’ in .../pkgs/development/compilers/ghc/common-hadrian.nix:579 is not available on the requested hostPlatform"
+        !lib.elem system [
+          "armv6l-linux"
+          "riscv64-linux"
+          "x86_64-freebsd"
+        ]
+      )
+      {
+        devShells.default = import ../shell.nix { inherit system; };
+      };
+
+  outputs = { inherit (config.perSystem.applied) devShells; };
+}
diff --git a/flake/formatter.nix b/flake/formatter.nix
new file mode 100644
index 000000000000..5b0287a81e33
--- /dev/null
+++ b/flake/formatter.nix
@@ -0,0 +1,33 @@
+{
+  config,
+  lib,
+  mkPerSystemOption,
+  ...
+}:
+{
+  imports = [
+    (mkPerSystemOption {
+      name = "formatter";
+      type = lib.types.package;
+    })
+  ];
+
+  perSystem.module =
+    { system, ... }:
+    lib.mkIf
+      (
+        !lib.elem system [
+          # Because "cannot bootstrap GHC on this platform ('armv6l-linux' with libc 'defaultLibc')"
+          "armv6l-linux"
+          # Because "cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')"
+          "riscv64-linux"
+          # Because "Package ‘go-1.22.12-freebsd-amd64-bootstrap’ in /nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/pkgs/development/compilers/go/binary.nix:50 is not available on the requested hostPlatform"
+          "x86_64-freebsd"
+        ]
+      )
+      {
+        formatter = (import ../ci { inherit system; }).fmt.pkg;
+      };
+
+  outputs = { inherit (config.perSystem.applied) formatter; };
+}
diff --git a/flake/outputs.nix b/flake/outputs.nix
new file mode 100644
index 000000000000..d811eeedb006
--- /dev/null
+++ b/flake/outputs.nix
@@ -0,0 +1,6 @@
+{ lib, ... }:
+{
+  options.outputs = lib.mkOption {
+    type = lib.types.lazyAttrsOf lib.types.unspecified;
+  };
+}
diff --git a/flake/per-system.nix b/flake/per-system.nix
new file mode 100644
index 000000000000..70bb645a3dfc
--- /dev/null
+++ b/flake/per-system.nix
@@ -0,0 +1,46 @@
+{ lib, return }:
+lib.getAttr return {
+  mkPerSystemOption =
+    {
+      name,
+      type,
+    }:
+    {
+      config.perSystem.module = {
+        options.${name} = lib.mkOption {
+          type = lib.types.nullOr type;
+          default = null;
+        };
+      };
+
+      options.perSystem.applied.${name} = lib.mkOption {
+        type = lib.types.lazyAttrsOf type;
+        default = { };
+      };
+    };
+
+  module =
+    { lib, config, ... }:
+    {
+      options.perSystem.module = lib.mkOption {
+        type = lib.types.deferredModule;
+      };
+
+      config.perSystem.applied = lib.pipe config.systems [
+        (map (
+          system:
+          let
+            perSystem = lib.evalModules {
+              specialArgs = { inherit system; };
+              modules = [ config.perSystem.module ];
+            };
+          in
+          lib.pipe perSystem.config [
+            (lib.filterAttrs (name: value: (value != null)))
+            (lib.mapAttrs (name: value: { ${system} = value; }))
+          ]
+        ))
+        lib.mkMerge
+      ];
+    };
+}
diff --git a/flake/systems.nix b/flake/systems.nix
new file mode 100644
index 000000000000..b0ef76d01e45
--- /dev/null
+++ b/flake/systems.nix
@@ -0,0 +1,7 @@
+{ lib, ... }:
+{
+  options.systems = lib.mkOption {
+    type = lib.types.listOf lib.types.str;
+  };
+  config.systems = lib.systems.flakeExposed;
+}
diff --git a/lib/flake-module.nix b/lib/flake-module.nix
new file mode 100644
index 000000000000..7c990a8d111e
--- /dev/null
+++ b/lib/flake-module.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  config,
+  self,
+  ...
+}:
+{
+  options.lib.overlays = lib.mkOption {
+    description = ''
+      The `lib` flake output is the [Nixpkgs library](https://nixos.org/manual/nixpkgs/unstable/#id-1.4)
+      extended with some additional attributes. Those are defined in other flake modules, such as the NixOS one.
+
+      DON'T USE `lib.extend` TO ADD NEW FUNCTIONALITY.
+      THIS WAS A MISTAKE. See the warning in `./default.nix`.
+    '';
+    type = lib.types.listOf (lib.types.functionTo lib.types.unspecified);
+  };
+
+  config = {
+    lib.overlays = [ (import ./flake-version-info.nix self) ];
+
+    outputs.lib = lib.foldl (cur: overlay: cur.extend overlay) lib config.lib.overlays;
+  };
+}
diff --git a/nixos/flake-module.nix b/nixos/flake-module.nix
new file mode 100644
index 000000000000..20a8d1cebbd2
--- /dev/null
+++ b/nixos/flake-module.nix
@@ -0,0 +1,149 @@
+{
+  config,
+  lib,
+  self,
+  ...
+}:
+{
+  perSystem.module =
+    psArgs@{ system, ... }:
+    {
+      # Test that ensures that the nixosSystem function can accept a lib argument
+      # Note: prefer not to extend or modify `lib`, especially if you want to share reusable modules
+      #       alternatives include: `import` a file, or put a custom library in an option or in `_module.args.<libname>`
+      checks =
+        lib.mkIf
+          (
+            psArgs.config.legacyPackages.stdenv.hostPlatform.isLinux
+            # Exclude power64 due to "libressl is not available on the requested hostPlatform" with hostPlatform being power64
+            && !psArgs.config.legacyPackages.targetPlatform.isPower64
+            # Exclude armv6l-linux because "cannot bootstrap GHC on this platform ('armv6l-linux' with libc 'defaultLibc')"
+            && system != "armv6l-linux"
+            # Exclude riscv64-linux because "cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')"
+            && system != "riscv64-linux"
+          )
+          {
+            nixosSystemAcceptsLib =
+              (config.outputs.lib.nixosSystem {
+                pkgs = psArgs.config.legacyPackages;
+                lib = config.outputs.lib.extend (
+                  final: prev: {
+                    ifThisFunctionIsMissingTheTestFails = final.id;
+                  }
+                );
+                modules = [
+                  ./modules/profiles/minimal.nix
+                  (
+                    { lib, ... }:
+                    lib.ifThisFunctionIsMissingTheTestFails {
+                      # Define a minimal config without eval warnings
+                      nixpkgs.hostPlatform = "x86_64-linux";
+                      boot.loader.grub.enable = false;
+                      fileSystems."/".device = "nodev";
+                      # See https://search.nixos.org/options?show=system.stateVersion&query=stateversion
+                      system.stateVersion = lib.trivial.release; # DON'T do this in real configs!
+                    }
+                  )
+                ];
+              }).config.system.build.toplevel;
+          };
+    };
+
+  outputs = {
+    htmlDocs.nixosManual =
+      (import ./release-small.nix {
+        nixpkgs = self;
+      }).nixos.manual;
+
+    /**
+      Optional modules that can be imported into a NixOS configuration.
+
+      Example:
+
+          # flake.nix
+          outputs = { nixpkgs, ... }: {
+            nixosConfigurations = {
+              foo = nixpkgs.lib.nixosSystem {
+                modules = [
+                  ./foo/configuration.nix
+                  nixpkgs.nixosModules.notDetected
+                ];
+              };
+            };
+          };
+    */
+    nixosModules = {
+      notDetected = ./modules/installer/scan/not-detected.nix;
+
+      /**
+        Make the `nixpkgs.*` configuration read-only. Guarantees that `pkgs`
+        is the way you initialize it.
+
+        Example:
+
+            {
+              imports = [ nixpkgs.nixosModules.readOnlyPkgs ];
+              nixpkgs.pkgs = nixpkgs.legacyPackages.x86_64-linux;
+            }
+      */
+      readOnlyPkgs = ./modules/misc/nixpkgs/read-only.nix;
+    };
+  };
+
+  lib.overlays = [
+    (final: prev: {
+      /**
+        Other NixOS-provided functionality, such as [`runTest`](https://nixos.org/manual/nixos/unstable/#sec-call-nixos-test-outside-nixos).
+        See also `lib.nixosSystem`.
+      */
+      nixos = import ./lib { lib = final; };
+
+      /**
+        Create a NixOS system configuration.
+
+        Example:
+
+            lib.nixosSystem {
+              modules = [ ./configuration.nix ];
+            }
+
+        Inputs:
+
+        - `modules` (list of paths or inline modules): The NixOS modules to include in the system configuration.
+
+        - `specialArgs` (attribute set): Extra arguments to pass to all modules, that are available in `imports` but can not be extended or overridden by the `modules`.
+
+        - `modulesLocation` (path): A default location for modules that aren't passed by path, used for error messages.
+
+        Legacy inputs:
+
+        - `system`: Legacy alias for `nixpkgs.hostPlatform`, but this is already set in the generated `hardware-configuration.nix`, included by `configuration.nix`.
+        - `pkgs`: Legacy alias for `nixpkgs.pkgs`; use `nixpkgs.pkgs` and `nixosModules.readOnlyPkgs` instead.
+      */
+      nixosSystem =
+        args:
+        import ./lib/eval-config.nix (
+          {
+            lib = final;
+            # Allow system to be set modularly in nixpkgs.system.
+            # We set it to null, to remove the "legacy" entrypoint's
+            # non-hermetic default.
+            system = null;
+
+            modules = args.modules ++ [
+              # This module is injected here since it exposes the nixpkgs self-path in as
+              # constrained of contexts as possible to avoid more things depending on it and
+              # introducing unnecessary potential fragility to changes in flakes itself.
+              #
+              # See: failed attempt to make pkgs.path not copy when using flakes:
+              # https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1023287913
+              {
+                config.nixpkgs.flake.source = self.outPath;
+              }
+            ];
+          }
+          // builtins.removeAttrs args [ "modules" ]
+        );
+    })
+  ];
+}
diff --git a/pkgs/top-level/flake-module.nix b/pkgs/top-level/flake-module.nix
new file mode 100644
index 000000000000..0bdf599be4a3
--- /dev/null
+++ b/pkgs/top-level/flake-module.nix
@@ -0,0 +1,66 @@
+{
+  config,
+  lib,
+  mkPerSystemOption,
+  self,
+  ...
+}:
+{
+  imports = [
+    (mkPerSystemOption {
+      name = "legacyPackages";
+      type = lib.types.unspecified;
+    })
+    (mkPerSystemOption {
+      name = "jobs";
+      type = lib.types.lazyAttrsOf lib.types.unspecified;
+    })
+  ];
+
+  /**
+    A nested structure of [packages](https://nix.dev/manual/nix/latest/glossary#package-attribute-set) and other values.
+
+    The "legacy" in `legacyPackages` doesn't imply that the packages exposed
+    through this attribute are "legacy" packages. Instead, `legacyPackages`
+    is used here as a substitute attribute name for `packages`. The problem
+    with `packages` is that it makes operations like `nix flake show
+    nixpkgs` unusably slow due to the sheer number of packages the Nix CLI
+    needs to evaluate. But when the Nix CLI sees a `legacyPackages`
+    attribute it displays `omitted` instead of evaluating all packages,
+    which keeps `nix flake show` on Nixpkgs reasonably fast, though less
+    information rich.
+
+    The reason why finding the tree structure of `legacyPackages` is slow,
+    is that for each attribute in the tree, it is necessary to check whether
+    the attribute value is a package or a package set that needs further
+    evaluation. Evaluating the attribute value tends to require a significant
+    amount of computation, even considering lazy evaluation.
+  */
+  perSystem.module =
+    psArgs@{ system, ... }:
+    {
+      legacyPackages = (
+        import ../.. {
+          inherit system;
+          overlays = import ./impure-overlays.nix ++ [
+            (final: prev: {
+              lib = prev.lib.extend (import ../../lib/flake-version-info.nix self);
+            })
+          ];
+        }
+      );
+
+      jobs = import ./release.nix {
+        nixpkgs = self;
+        inherit system;
+      };
+
+      checks =
+        lib.mkIf
+          # Exclude x86_64-freebsd because "Failed to evaluate rustc-wrapper-1.85.0: «broken»: is marked as broken"
+          (system != "x86_64-freebsd")
+          { tarball = psArgs.config.jobs.tarball; };
+    };
+
+  outputs = { inherit (config.perSystem.applied) legacyPackages; };
+}
