From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] wip: fiduswriter: init module
Date: Fri, 19 Jun 2026 10:45:30 +0000
Message-ID: <533259.patch.1c906c2b6b6c@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/1c906c2b6b6cc435c9a43b0e7d97c9adb2d86c12
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/fiduswriter.nix | 103 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/fiduswriter/basic.nix             |  55 ++++++++++
 nixos/tests/fiduswriter/config.nix            |   7 ++
 nixos/tests/fiduswriter/default.nix           |   7 ++
 pkgs/by-name/fi/fiduswriter/package.nix       |   4 +-
 7 files changed, 176 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/fiduswriter.nix
 create mode 100644 nixos/tests/fiduswriter/basic.nix
 create mode 100644 nixos/tests/fiduswriter/config.nix
 create mode 100644 nixos/tests/fiduswriter/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3467f312c430..a57fdc194884 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1654,6 +1654,7 @@
   ./services/web-apps/ente.nix
   ./services/web-apps/fediwall.nix
   ./services/web-apps/fider.nix
+  ./services/web-apps/fiduswriter.nix
   ./services/web-apps/filebrowser.nix
   ./services/web-apps/firefly-iii-data-importer.nix
   ./services/web-apps/firefly-iii.nix
diff --git a/nixos/modules/services/web-apps/fiduswriter.nix b/nixos/modules/services/web-apps/fiduswriter.nix
new file mode 100644
index 000000000000..e6e00c58cd43
--- /dev/null
+++ b/nixos/modules/services/web-apps/fiduswriter.nix
@@ -0,0 +1,103 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    ;
+
+  cfg = config.services.fiduswriter;
+  stateDir = "/var/lib/fiduswriter";
+in
+
+{
+  options = {
+    services.fiduswriter = {
+      enable = mkEnableOption "fiduswriter";
+      package = lib.mkPackageOption pkgs "fiduswriter" { };
+
+      address = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = "Fidus Writer address";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 8000;
+        description = "Fidus Writer port";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.fiduswriter = {
+      description = "Fidus Writer Collaborative Editor";
+      environment = {
+        PROJECT_PATH = stateDir;
+        PYTHONPATH = "${cfg.package.env.PYTHONPATH}";
+        SRC_PATH = "${cfg.package}/${pkgs.python3.sitePackages}/fiduswriter";
+
+        GRANIAN_HOST = cfg.address;
+        GRANIAN_PORT = toString cfg.port;
+
+        STATIC_ROOT = "${cfg.package.passthru.frontend}/static-collected";
+      };
+
+      serviceConfig = {
+        DynamicUser = true;
+        User = "fiduswriter";
+        Group = "fiduswriter";
+
+        ExecStart = "${cfg.package}/bin/fiduswriter-start";
+
+        Restart = "on-failure";
+        RestartSec = "5s";
+      };
+
+      wantedBy = [
+        "multi-user.target"
+      ];
+      after = [
+        "network.target"
+        "postgresql.service"
+        "redis.service"
+      ];
+      wants = [
+        "redis.service"
+      ];
+    };
+
+    # TODO:
+    # - toggle local?
+    # - options?
+    services.postgresql = {
+      enable = true;
+      ensureDatabases = [
+        "fiduswriter"
+      ];
+      ensureUsers = [
+        {
+          name = "fiduswriter";
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    # TODO:
+    # - toggle local?
+    # - options?
+    services.redis.servers."" = {
+      enable = true;
+    };
+
+    # TODO: firewall options
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c893b7bc7e8f..86eab9ed2b70 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -553,6 +553,7 @@ in
   ferm = runTest ./ferm.nix;
   ferretdb = import ./ferretdb.nix { inherit pkgs runTest; };
   fider = runTest ./fider.nix;
+  fiduswriter = import ./fiduswriter { inherit pkgs runTest; };
   filebrowser = runTest ./filebrowser.nix;
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
   firefly-iii = runTest ./firefly-iii.nix;
diff --git a/nixos/tests/fiduswriter/basic.nix b/nixos/tests/fiduswriter/basic.nix
new file mode 100644
index 000000000000..f75f83062d5c
--- /dev/null
+++ b/nixos/tests/fiduswriter/basic.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "FidusWriter basic";
+
+  nodes = {
+    machine =
+      { ... }:
+      {
+        imports = [
+          ./config.nix
+        ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
+
+      machine.succeed()
+    '';
+
+  # Debug interactively with:
+  # - nix run -f . nixosTests.fiduswriter.basic.driverInteractive
+  # - run_tests()
+  interactive.sshBackdoor.enable = true;
+  interactive.nodes = {
+    machine =
+      { config, ... }:
+      {
+        services.icosa-gallery.host = "0.0.0.0";
+
+        # forward ports from VM to host
+        virtualisation.forwardPorts =
+          let
+            inherit (config.services.icosa-gallery) port;
+          in
+          [
+            {
+              from = "host";
+              host = { inherit port; };
+              guest = { inherit port; };
+            }
+          ];
+
+        # forwarded ports need to be accessible
+        networking.firewall.enable = false;
+      };
+  };
+}
diff --git a/nixos/tests/fiduswriter/config.nix b/nixos/tests/fiduswriter/config.nix
new file mode 100644
index 000000000000..2c5c25f1be07
--- /dev/null
+++ b/nixos/tests/fiduswriter/config.nix
@@ -0,0 +1,7 @@
+{
+  services.fiduswriter = {
+    enable = true;
+    address = "0.0.0.0";
+    port = 8000;
+  };
+}
diff --git a/nixos/tests/fiduswriter/default.nix b/nixos/tests/fiduswriter/default.nix
new file mode 100644
index 000000000000..f4e6a287240d
--- /dev/null
+++ b/nixos/tests/fiduswriter/default.nix
@@ -0,0 +1,7 @@
+{
+  pkgs,
+  runTest,
+}:
+{
+  basic = runTest ./basic.nix;
+}
diff --git a/pkgs/by-name/fi/fiduswriter/package.nix b/pkgs/by-name/fi/fiduswriter/package.nix
index 27a23cb82211..1fff58424402 100644
--- a/pkgs/by-name/fi/fiduswriter/package.nix
+++ b/pkgs/by-name/fi/fiduswriter/package.nix
@@ -115,7 +115,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   env.FIDUS_OUT_DIR = "${placeholder "out"}/${python3Packages.python.sitePackages}";
-  env.PYTHONPATH = "${finalAttrs.passthru.pythonPath}";
+  env.PYTHONPATH = "${finalAttrs.passthru.pythonPath}:${finalAttrs.env.FIDUS_OUT_DIR}";
 
   makeWrapperArgs = [
     "--chdir"
@@ -128,7 +128,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--prefix"
     "PYTHONPATH"
     ":"
-    "${finalAttrs.passthru.pythonPath}:${finalAttrs.env.FIDUS_OUT_DIR}"
+    "${finalAttrs.env.PYTHONPATH}"
   ];
 
   postFixup = ''
