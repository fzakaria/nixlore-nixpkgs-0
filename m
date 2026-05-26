From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/modular-services: add per-user services in `users.users.<name>.services`
Date: Tue, 26 May 2026 17:22:24 +0000
Message-ID: <524517.patch.ad1a0ea45ba2@nixpkgs.nixlore.dev>
In-Reply-To: <524517@nixpkgs.nixlore.dev>
References: <524517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524517/commits/ad1a0ea45ba2791fa9614bf587581cd361ffdf1c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run modular services as user-specific systemd services.
`configData` is in `etc/xdg/user-services`, units in `etc/xdg/systemd/user`
(`XDG_CONFIG_DIRS`).

Assisted-by: Claude:claude-fable-5-2
---
 .../manual/development/modular-services.md    |   1 +
 nixos/modules/system/service/README.md        |   2 +-
 nixos/modules/system/service/systemd/lib.nix  |   4 +-
 .../system/service/systemd/user-test.nix      |  93 ++++++++++
 nixos/modules/system/service/systemd/user.nix | 161 +++++++++++++++++-
 nixos/tests/modular-user-service.nix          |  36 +++-
 6 files changed, 288 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
index d2d8671a1c26..d210f8aa9dd3 100644
--- a/nixos/doc/manual/development/modular-services.md
+++ b/nixos/doc/manual/development/modular-services.md
@@ -21,6 +21,7 @@ NixOS provides these options into which such modules can be plugged:
 
 - `system.services.<name>`: systemd system services.
 - `system.userServices.<name>`: systemd user services. The user manager of each user loads them.
+- `users.users.<user>.services.<name>`: systemd user services of one user. Only the user manager of that user loads them.
 
 Crucially, these options have the type [`attrsOf`] [`submodule`].
 The name of the service is the attribute name corresponding to `attrsOf`.
diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
index 391838ba2cc5..3cb9412613b9 100644
--- a/nixos/modules/system/service/README.md
+++ b/nixos/modules/system/service/README.md
@@ -45,7 +45,7 @@ Many services implement automatic reloading or reloading on e.g. `SIGUSR1`, but
 
 - **Portable base**: The `configData` interface is declared in `lib/services/config-data.nix`, making it available to all service manager implementations.
 
-- **Systemd integration**: The functions in `systemd/lib.nix` collect the `configData` entries of the services. `systemd/system.nix` maps them to `environment.etc` entries under `/etc/system-services/`, and `systemd/user.nix` maps them to `/etc/user-services/` for `system.userServices`.
+- **Systemd integration**: The functions in `systemd/lib.nix` collect the `configData` entries of the services. `systemd/system.nix` maps them to `environment.etc` entries under `/etc/system-services/`, and `systemd/user.nix` maps them to `/etc/user-services/` for `system.userServices`, or to `etc/xdg/user-services/` in the profile of the user for `users.users.<user>.services`.
 
 - **Path computation**: `systemd/config-data-path.nix` recursively computes unique paths for services and sub-services (e.g., `/etc/system-services/webserver/` vs `/etc/system-services/webserver-api/`).
   It is an `importApply` style module: a function that takes the base path, such as `/etc/system-services`, and returns the module.
diff --git a/nixos/modules/system/service/systemd/lib.nix b/nixos/modules/system/service/systemd/lib.nix
index f601095bcb70..8daebb342ea4 100644
--- a/nixos/modules/system/service/systemd/lib.nix
+++ b/nixos/modules/system/service/systemd/lib.nix
@@ -1,8 +1,8 @@
 # Functions for using modular services with systemd.
 #
 # Callers:
-# - ./system.nix: `system.services`, system units
-# - ./user.nix: `system.userServices`, user units
+# - `./system.nix`: `system.services`, system units
+# - `./user.nix`: `system.userServices` and `users.users.<name>.services`, user units
 { lib }:
 
 let
diff --git a/nixos/modules/system/service/systemd/user-test.nix b/nixos/modules/system/service/systemd/user-test.nix
index ba46c4bbf4e2..8c1d825b1a7a 100644
--- a/nixos/modules/system/service/systemd/user-test.nix
+++ b/nixos/modules/system/service/systemd/user-test.nix
@@ -2,6 +2,7 @@
 #   nix-build -A nixosTests.modularUserServiceUnit
 
 {
+  lib,
   evalSystem,
   runCommand,
   hello,
@@ -29,6 +30,40 @@ let
         ];
       };
 
+      users.users.alice = {
+        isNormalUser = true;
+        services.hello = {
+          process.argv = [
+            hello'
+            "--greeting"
+            "hi alice"
+          ];
+          configData."greeting.txt".text = "alice";
+        };
+        services.bar = {
+          process.argv = [
+            hello'
+            "--greeting"
+            "bar"
+          ];
+          services.db.process.argv = [
+            hello'
+            "--greeting"
+            "bar-db"
+          ];
+        };
+      };
+
+      users.users.bob = {
+        isNormalUser = true;
+        # bob's hello unit is not alice's
+        services.hello.process.argv = [
+          hello'
+          "--greeting"
+          "hi bob"
+        ];
+      };
+
       system.stateVersion = "26.05";
       fileSystems."/" = {
         device = "/test/dummy";
@@ -38,14 +73,44 @@ let
     }
   );
 
+  # A per-user service with a unit name that `system.userServices` also uses
+  clashing = evalSystem {
+    system.userServices.greet.process.argv = [ "/bin/true" ];
+    users.users.alice = {
+      isNormalUser = true;
+      services.greet.process.argv = [ "/bin/true" ];
+      # no clash: the sub-service is `alice-db`, not `greet-db`
+      services.alice.services.db.process.argv = [ "/bin/true" ];
+    };
+    system.stateVersion = "26.05";
+    fileSystems."/" = {
+      device = "/test/dummy";
+      fsType = "auto";
+    };
+    boot.loader.grub.enable = false;
+  };
+  clashMessages = map (a: a.message) (lib.filter (a: !a.assertion) clashing.config.assertions);
+
   inherit (machine.config.system.build) toplevel;
+
+  aliceProfile = machine.config.environment.etc."profiles/per-user/alice".source;
+  bobProfile = machine.config.environment.etc."profiles/per-user/bob".source;
+  aliceHelloPath = machine.config.users.users.alice.services.hello.configData."greeting.txt".path;
 in
+assert lib.assertMsg (
+  lib.length clashMessages == 1
+  && lib.hasInfix "users.users.alice.services" (lib.head clashMessages)
+  && lib.hasInfix "`greet.service`" (lib.head clashMessages)
+  && !lib.hasInfix "alice-db" (lib.head clashMessages)
+) "unexpected assertions for unit name clashes: ${builtins.toJSON clashMessages}";
 runCommand "test-modular-user-service-systemd-units"
   {
     passthru = {
       inherit
         machine
         toplevel
+        aliceProfile
+        bobProfile
         ;
     };
   }
@@ -64,6 +129,34 @@ runCommand "test-modular-user-service-systemd-units"
 
       # `configData` is in `/etc/user-services`
       [[ $(cat ${toplevel}/etc/user-services/greet/greeting.txt) == everyone ]]
+
+      # per-user services are not in `/etc/systemd/user`, where all users can see them
+      for unit in hello bar bar-db; do
+        [[ ! -e ${toplevel}/etc/systemd/user/$unit.service ]]
+      done
+      [[ -z $(grep -r -l -e 'hi alice' -e 'hi bob' ${toplevel}/etc/systemd/user/) ]]
+
+      # alice's profile has her units, with local names, in `etc/xdg`, which the
+      # user manager searches before `/etc/systemd/user`
+      grep '"hi alice"' ${aliceProfile}/etc/xdg/systemd/user/hello.service
+      grep '"bar"' ${aliceProfile}/etc/xdg/systemd/user/bar.service
+      grep '"bar-db"' ${aliceProfile}/etc/xdg/systemd/user/bar-db.service
+
+      # the user manager starts its units
+      [[ -e ${aliceProfile}/etc/xdg/systemd/user/default.target.wants/hello.service ]]
+      [[ -e ${aliceProfile}/etc/xdg/systemd/user/default.target.wants/bar.service ]]
+      [[ -e ${aliceProfile}/etc/xdg/systemd/user/default.target.wants/bar-db.service ]]
+      [[ ! -e ${aliceProfile}/etc/xdg/systemd/user/multi-user.target.wants ]]
+
+      # alice's `configData` is in her profile
+      [[ ${aliceHelloPath} == /etc/profiles/per-user/alice/etc/xdg/user-services/hello/greeting.txt ]]
+      [[ $(cat ${aliceProfile}/etc/xdg/user-services/hello/greeting.txt) == alice ]]
+
+      # bob's profile only has his units
+      grep '"hi bob"' ${bobProfile}/etc/xdg/systemd/user/hello.service
+      [[ -z $(grep '"hi alice"' ${bobProfile}/etc/xdg/systemd/user/hello.service) ]]
+      [[ ! -e ${bobProfile}/etc/xdg/systemd/user/bar.service ]]
+      [[ ! -e ${bobProfile}/etc/xdg/user-services/hello/greeting.txt ]]
     )
     touch $out
   ''
diff --git a/nixos/modules/system/service/systemd/user.nix b/nixos/modules/system/service/systemd/user.nix
index 27c86f005610..d89de2f59559 100644
--- a/nixos/modules/system/service/systemd/user.nix
+++ b/nixos/modules/system/service/systemd/user.nix
@@ -3,11 +3,14 @@
   config,
   options,
   pkgs,
+  utils,
   ...
 }:
 
 let
   inherit (lib)
+    concatLists
+    mapAttrsToList
     mkOption
     types
     ;
@@ -38,8 +41,109 @@ let
       extraModules = [ userDefaults ];
     };
 
+  userProfile = userName: "/etc/profiles/per-user/${userName}";
+
+  # A package with the units and `configData` files of the services of one user.
+  # The package goes into the profile of the user. The units are in
+  # `etc/xdg/systemd/user` of the profile, which is in the `XDG_CONFIG_DIRS` of
+  # the user manager. Thus, only the user manager of this user loads the units,
+  # and the user manager finds them before the units in `/etc/systemd/user`.
+  makeUserPackage =
+    userName: services:
+    let
+      inherit (utils.systemdUtils.lib) generateUnits serviceToUnit socketToUnit;
+
+      units = systemd-lib.toSystemd services;
+
+      evaluated =
+        (lib.evalModules {
+          modules = [
+            {
+              options = {
+                services = mkOption { type = utils.systemdUtils.types.services; };
+                sockets = mkOption { type = utils.systemdUtils.types.sockets; };
+                units = mkOption { type = utils.systemdUtils.types.units; };
+              };
+            }
+            (
+              { config, ... }:
+              {
+                services = units.services;
+                sockets = units.sockets;
+                units =
+                  lib.mapAttrs' (n: v: lib.nameValuePair "${n}.service" (serviceToUnit v)) config.services
+                  // lib.mapAttrs' (n: v: lib.nameValuePair "${n}.socket" (socketToUnit v)) config.sockets;
+              }
+            )
+          ];
+        }).config;
+
+      unitDir = generateUnits {
+        type = "user";
+        inherit (evaluated) units;
+        upstreamUnits = [ ];
+        upstreamWants = [ ];
+        packages = [ ];
+      };
+
+      files = systemd-lib.relativeConfigData (userProfile userName) units.configData;
+    in
+    pkgs.runCommand "user-services-${userName}" { preferLocalBuild = true; } ''
+      mkdir -p $out/etc/xdg/systemd
+      cp -rP ${unitDir} $out/etc/xdg/systemd/user
+      ${lib.concatStrings (
+        mapAttrsToList (
+          path: file:
+          lib.optionalString file.enable ''
+            mkdir -p "$(dirname ${lib.escapeShellArg "${placeholder "out"}/${path}"})"
+            ln -s ${lib.escapeShellArg file.source} ${lib.escapeShellArg "${placeholder "out"}/${path}"}
+          ''
+        ) files
+      )}
+    '';
+
   globalServices = config.system.userServices;
   globalUnits = systemd-lib.toSystemd globalServices;
+
+  # The unit file names of a `toSystemd` result.
+  unitFileNames =
+    units:
+    map (n: "${n}.service") (lib.attrNames units.services)
+    ++ map (n: "${n}.socket") (lib.attrNames units.sockets);
+
+  # The unit file names in `/etc/systemd/user`, which includes `system.userServices`.
+  globalUnitFileNames = unitFileNames {
+    services = config.systemd.user.services;
+    sockets = config.systemd.user.sockets;
+  };
+
+  # A per-user unit with the name of a global unit replaces the global unit for
+  # this user. With sub-services, this replaces only some of the units of a
+  # service. Thus, we do not allow it.
+  clashAssertion =
+    userName: user:
+    let
+      clashes = lib.intersectLists globalUnitFileNames (
+        unitFileNames (systemd-lib.toSystemd user.services)
+      );
+    in
+    {
+      assertion = clashes == [ ];
+      message = ''
+        ${
+          lib.showOption (
+            options.users.users.loc
+            ++ [
+              userName
+              "services"
+            ]
+          )
+        }: these units have the same names as units in `systemd.user`, for example from `system.userServices`: ${
+          lib.concatMapStringsSep ", " (n: "`${n}`") clashes
+        }.
+        Rename the services, so that each unit has a unique name.
+      '';
+    };
 in
 {
   _class = "nixos";
@@ -49,17 +153,70 @@ in
       description = ''
         A collection of NixOS [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured as systemd user services.
         The user manager of each user loads these services.
+        To give services to one user only, use [](#opt-users.users._name_.services).
       '';
       type = types.attrsOf (configure "/etc/user-services").serviceSubmodule;
       default = { };
       visible = "shallow";
     };
+
+    users.users = mkOption {
+      type = types.attrsOf (
+        types.submodule (
+          { name, config, ... }:
+          {
+            options.services = mkOption {
+              description = ''
+                A collection of NixOS [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured as systemd user services of this user.
+                The units and `configData` files are in the profile of the user, so that only the user manager of this user loads them.
+                The unit names must be different from the names of units in `systemd.user`, such as the units of [](#opt-system.userServices).
+                To give services to all users, use [](#opt-system.userServices).
+              '';
+              type = types.attrsOf (configure "${userProfile name}/etc/xdg/user-services").serviceSubmodule;
+              default = { };
+              visible = "shallow";
+            };
+
+            config.packages = lib.mkIf (config.services != { }) [
+              (makeUserPackage name config.services)
+            ];
+          }
+        )
+      );
+    };
   };
 
   config = {
-    assertions = systemd-lib.getAssertions options.system.userServices.loc globalServices;
+    assertions =
+      systemd-lib.getAssertions options.system.userServices.loc globalServices
+      ++ concatLists (
+        mapAttrsToList (
+          userName: user:
+          systemd-lib.getAssertions (
+            options.users.users.loc
+            ++ [
+              userName
+              "services"
+            ]
+          ) user.services
+        ) config.users.users
+      )
+      ++ mapAttrsToList clashAssertion config.users.users;
 
-    warnings = systemd-lib.getWarnings options.system.userServices.loc globalServices;
+    warnings =
+      systemd-lib.getWarnings options.system.userServices.loc globalServices
+      ++ concatLists (
+        mapAttrsToList (
+          userName: user:
+          systemd-lib.getWarnings (
+            options.users.users.loc
+            ++ [
+              userName
+              "services"
+            ]
+          ) user.services
+        ) config.users.users
+      );
 
     systemd.user.services = globalUnits.services;
 
diff --git a/nixos/tests/modular-user-service.nix b/nixos/tests/modular-user-service.nix
index 81820a0f33e9..271cf3457450 100644
--- a/nixos/tests/modular-user-service.nix
+++ b/nixos/tests/modular-user-service.nix
@@ -4,13 +4,20 @@
 
   nodes.machine =
     { pkgs, ... }:
-    {
-      system.userServices.everyone.process.argv = [
+    let
+      sleep = [
         "${pkgs.coreutils}/bin/sleep"
         "infinity"
       ];
+    in
+    {
+      system.userServices.everyone.process.argv = sleep;
+
+      users.users.alice = {
+        isNormalUser = true;
+        services.hello.process.argv = sleep;
+      };
 
-      users.users.alice.isNormalUser = true;
       users.users.bob.isNormalUser = true;
 
       system.stateVersion = "26.05";
@@ -23,7 +30,28 @@
     # start the user managers without interactive login
     machine.succeed("loginctl enable-linger alice bob")
 
-    # Global user services start for all users.
+    for user in ["alice", "bob"]:
+        machine.wait_until_succeeds(
+            f"systemctl --user --machine={user}@ is-active basic.target", timeout=30
+        )
+
+    # alice gets her `hello` unit
+    machine.wait_until_succeeds(
+        "systemctl --user --machine=alice@ is-active hello.service", timeout=30
+    )
+
+    # alice's unit is in `XDG_CONFIG_DIRS`, which has priority over `/etc/systemd/user`
+    machine.succeed(
+        "systemctl --user --machine=alice@ show -P FragmentPath hello.service"
+        " | grep -qx /etc/profiles/per-user/alice/etc/xdg/systemd/user/hello.service"
+    )
+
+    # bob doesn't have alice's unit
+    machine.succeed(
+        "systemctl --user --machine=bob@ show -P LoadState hello.service | grep -qx not-found"
+    )
+
+    # global user services start for all users
     for user in ["alice", "bob"]:
         machine.wait_until_succeeds(
             f"systemctl --user --machine={user}@ is-active everyone.service", timeout=30
