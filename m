From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/modular-services: add `system.userServices`
Date: Tue, 26 May 2026 17:22:23 +0000
Message-ID: <524517.patch.d30f26420301@nixpkgs.nixlore.dev>
In-Reply-To: <524517@nixpkgs.nixlore.dev>
References: <524517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524517/commits/d30f264203018ac54398ce6f4675dc6728ab1c30
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New option `system.userServices` runs modular services as systemd user services.
These load for each user. Their services are in `/etc/systemd/user`, their
`configData` files `/etc/user-services`.

Assisted-by: Claude:claude-fable-5-2
---
 .../manual/development/modular-services.md    |  6 +-
 nixos/modules/system/service/README.md        |  2 +-
 nixos/modules/system/service/systemd/lib.nix  |  1 +
 .../system/service/systemd/user-test.nix      | 69 +++++++++++++++++++
 nixos/modules/system/service/systemd/user.nix | 69 ++++++++++++++++++-
 nixos/tests/all-tests.nix                     |  4 ++
 nixos/tests/modular-user-service.nix          | 32 +++++++++
 7 files changed, 178 insertions(+), 5 deletions(-)
 create mode 100644 nixos/modules/system/service/systemd/user-test.nix
 create mode 100644 nixos/tests/modular-user-service.nix

diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
index a63dc9030e6e..d2d8671a1c26 100644
--- a/nixos/doc/manual/development/modular-services.md
+++ b/nixos/doc/manual/development/modular-services.md
@@ -17,10 +17,10 @@ For NixOS this is the module wrapping [`systemd`](https://systemd.io/), on `nix-
 A *modular service* is a [module] that defines values for a core set of options declared in the service management component of a configuration management framework, including which program to run.
 Since it's a module, it can be composed with other modules via `imports` to extend its functionality.
 
-NixOS provides two options into which such modules can be plugged:
+NixOS provides these options into which such modules can be plugged:
 
-- `system.services.<name>`
-- an option for user services (TBD)
+- `system.services.<name>`: systemd system services.
+- `system.userServices.<name>`: systemd user services. The user manager of each user loads them.
 
 Crucially, these options have the type [`attrsOf`] [`submodule`].
 The name of the service is the attribute name corresponding to `attrsOf`.
diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
index 7fab9cc52960..391838ba2cc5 100644
--- a/nixos/modules/system/service/README.md
+++ b/nixos/modules/system/service/README.md
@@ -45,7 +45,7 @@ Many services implement automatic reloading or reloading on e.g. `SIGUSR1`, but
 
 - **Portable base**: The `configData` interface is declared in `lib/services/config-data.nix`, making it available to all service manager implementations.
 
-- **Systemd integration**: The functions in `systemd/lib.nix` collect the `configData` entries of the services. `systemd/system.nix` maps them to `environment.etc` entries under `/etc/system-services/`.
+- **Systemd integration**: The functions in `systemd/lib.nix` collect the `configData` entries of the services. `systemd/system.nix` maps them to `environment.etc` entries under `/etc/system-services/`, and `systemd/user.nix` maps them to `/etc/user-services/` for `system.userServices`.
 
 - **Path computation**: `systemd/config-data-path.nix` recursively computes unique paths for services and sub-services (e.g., `/etc/system-services/webserver/` vs `/etc/system-services/webserver-api/`).
   It is an `importApply` style module: a function that takes the base path, such as `/etc/system-services`, and returns the module.
diff --git a/nixos/modules/system/service/systemd/lib.nix b/nixos/modules/system/service/systemd/lib.nix
index 7def64fbfae0..f601095bcb70 100644
--- a/nixos/modules/system/service/systemd/lib.nix
+++ b/nixos/modules/system/service/systemd/lib.nix
@@ -2,6 +2,7 @@
 #
 # Callers:
 # - ./system.nix: `system.services`, system units
+# - ./user.nix: `system.userServices`, user units
 { lib }:
 
 let
diff --git a/nixos/modules/system/service/systemd/user-test.nix b/nixos/modules/system/service/systemd/user-test.nix
new file mode 100644
index 000000000000..ba46c4bbf4e2
--- /dev/null
+++ b/nixos/modules/system/service/systemd/user-test.nix
@@ -0,0 +1,69 @@
+# Run:
+#   nix-build -A nixosTests.modularUserServiceUnit
+
+{
+  evalSystem,
+  runCommand,
+  hello,
+  ...
+}:
+
+let
+  machine = evalSystem (
+    { lib, ... }:
+    let
+      hello' = lib.getExe hello;
+    in
+    {
+      system.userServices.greet = {
+        process.argv = [
+          hello'
+          "--greeting"
+          "hi everyone"
+        ];
+        configData."greeting.txt".text = "everyone";
+        services.db.process.argv = [
+          hello'
+          "--greeting"
+          "greet-db"
+        ];
+      };
+
+      system.stateVersion = "26.05";
+      fileSystems."/" = {
+        device = "/test/dummy";
+        fsType = "auto";
+      };
+      boot.loader.grub.enable = false;
+    }
+  );
+
+  inherit (machine.config.system.build) toplevel;
+in
+runCommand "test-modular-user-service-systemd-units"
+  {
+    passthru = {
+      inherit
+        machine
+        toplevel
+        ;
+    };
+  }
+  ''
+    (
+      set -x
+
+      # global user services are in /etc/systemd/user
+      grep '"hi everyone"' ${toplevel}/etc/systemd/user/greet.service
+      grep '"greet-db"' ${toplevel}/etc/systemd/user/greet-db.service
+
+      # user managers start their services and sub-services
+      [[ -e ${toplevel}/etc/systemd/user/default.target.wants/greet.service ]]
+      [[ -e ${toplevel}/etc/systemd/user/default.target.wants/greet-db.service ]]
+      [[ ! -e ${toplevel}/etc/systemd/user/multi-user.target.wants ]]
+
+      # `configData` is in `/etc/user-services`
+      [[ $(cat ${toplevel}/etc/user-services/greet/greeting.txt) == everyone ]]
+    )
+    touch $out
+  ''
diff --git a/nixos/modules/system/service/systemd/user.nix b/nixos/modules/system/service/systemd/user.nix
index 514731233b09..27c86f005610 100644
--- a/nixos/modules/system/service/systemd/user.nix
+++ b/nixos/modules/system/service/systemd/user.nix
@@ -1,3 +1,70 @@
-# TBD, analogous to system.nix but for user units
 {
+  lib,
+  config,
+  options,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkOption
+    types
+    ;
+
+  systemd-lib = import ./lib.nix { inherit lib; };
+
+  # start user services by default
+  userDefaults =
+    { lib, ... }:
+    {
+      _class = "service";
+      options.services = mkOption {
+        type = types.attrsOf (
+          types.submoduleWith {
+            modules = [ userDefaults ];
+          }
+        );
+      };
+      # override `./service.nix`'s default
+      config.systemd.services."".wantedBy = lib.mkOverride 900 [ "default.target" ];
+    };
+
+  configure =
+    configDataPath:
+    systemd-lib.configure {
+      inherit pkgs configDataPath;
+      systemdPackage = config.systemd.package;
+      extraModules = [ userDefaults ];
+    };
+
+  globalServices = config.system.userServices;
+  globalUnits = systemd-lib.toSystemd globalServices;
+in
+{
+  _class = "nixos";
+
+  options = {
+    system.userServices = mkOption {
+      description = ''
+        A collection of NixOS [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured as systemd user services.
+        The user manager of each user loads these services.
+      '';
+      type = types.attrsOf (configure "/etc/user-services").serviceSubmodule;
+      default = { };
+      visible = "shallow";
+    };
+  };
+
+  config = {
+    assertions = systemd-lib.getAssertions options.system.userServices.loc globalServices;
+
+    warnings = systemd-lib.getWarnings options.system.userServices.loc globalServices;
+
+    systemd.user.services = globalUnits.services;
+
+    systemd.user.sockets = globalUnits.sockets;
+
+    environment.etc = systemd-lib.relativeConfigData "/etc" globalUnits.configData;
+  };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..1cbc6aaee40c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1162,6 +1162,10 @@ in
   modularService = pkgsLinux.callPackage ../modules/system/service/systemd/test.nix {
     inherit evalSystem;
   };
+  modularUserService = runTest ./modular-user-service.nix;
+  modularUserServiceUnit = pkgsLinux.callPackage ../modules/system/service/systemd/user-test.nix {
+    inherit evalSystem;
+  };
   moduleStateRevisions = pkgs.callPackage ./moduleStateRevisions.nix { };
   molly-brown = runTest ./molly-brown.nix;
   mollysocket = runTest ./mollysocket.nix;
diff --git a/nixos/tests/modular-user-service.nix b/nixos/tests/modular-user-service.nix
new file mode 100644
index 000000000000..81820a0f33e9
--- /dev/null
+++ b/nixos/tests/modular-user-service.nix
@@ -0,0 +1,32 @@
+{
+  _class = "nixosTest";
+  name = "modular-user-service";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      system.userServices.everyone.process.argv = [
+        "${pkgs.coreutils}/bin/sleep"
+        "infinity"
+      ];
+
+      users.users.alice.isNormalUser = true;
+      users.users.bob.isNormalUser = true;
+
+      system.stateVersion = "26.05";
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    # start the user managers without interactive login
+    machine.succeed("loginctl enable-linger alice bob")
+
+    # Global user services start for all users.
+    for user in ["alice", "bob"]:
+        machine.wait_until_succeeds(
+            f"systemctl --user --machine={user}@ is-active everyone.service", timeout=30
+        )
+  '';
+}
