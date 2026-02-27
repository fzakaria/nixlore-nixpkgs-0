From: "ZHANG Yuntian" <yt@radxa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.unittcms: init
Date: Fri, 27 Feb 2026 08:36:58 +0000
Message-ID: <494637.patch.9430bc2c3326@nixpkgs.nixlore.dev>
In-Reply-To: <494637@nixpkgs.nixlore.dev>
References: <494637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494637/commits/9430bc2c33260a620c85e5646e74ca685e568d7e
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/web-apps/unittcms.nix             | 56 +++++++++++++++++++
 pkgs/by-name/un/unittcms/backend/default.nix  |  7 +++
 pkgs/by-name/un/unittcms/frontend/default.nix |  7 +++
 4 files changed, 71 insertions(+)
 create mode 100644 nixos/tests/web-apps/unittcms.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7892274095aa..0def19a346ff 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1677,6 +1677,7 @@ in
   unifi = runTest ./unifi.nix;
   unit-perl = runTest ./web-servers/unit-perl.nix;
   unit-php = runTest ./web-servers/unit-php.nix;
+  unittcms = runTest ./web-apps/unittcms.nix;
   upnp.iptables = handleTest ./upnp.nix { useNftables = false; };
   upnp.nftables = handleTest ./upnp.nix { useNftables = true; };
   uptermd = runTest ./uptermd.nix;
diff --git a/nixos/tests/web-apps/unittcms.nix b/nixos/tests/web-apps/unittcms.nix
new file mode 100644
index 000000000000..5739eee3d948
--- /dev/null
+++ b/nixos/tests/web-apps/unittcms.nix
@@ -0,0 +1,56 @@
+{ lib, pkgs, ... }:
+
+let
+  secretKeyFile = pkgs.writeText "secretKeyFile" ''
+    V7f1CwQqAcwo80UEIJEjc5gVQUSSx5ohQ9GSrr12
+  '';
+in
+{
+  name = "unittcms";
+  meta.maintainers = with lib.maintainers; [ RadxaYuntian ];
+
+  nodes.machine =
+    { config, ... }:
+    {
+      services = {
+        unittcms = {
+          enable = true;
+          secretKeyFile = secretKeyFile;
+        };
+
+        nginx = {
+          enable = true;
+          virtualHosts."${config.services.unittcms.hostname}".locations = {
+            "/".proxyPass =
+              "http://${config.services.unittcms.hostname}:${toString config.services.unittcms.frontendPort}";
+            "/api/".proxyPass = "http://127.0.0.1:${toString config.services.unittcms.backendPort}/";
+          };
+        };
+      };
+
+      systemd.services = {
+        unittcms-backend.enableStrictShellChecks = true;
+        unittcms-frontend.enableStrictShellChecks = true;
+      };
+    };
+
+  testScript = ''
+    # Ensure the service is started and reachable
+    machine.wait_for_unit("unittcms-backend.service")
+    machine.wait_for_open_port(8001)
+    machine.succeed("curl --fail http://127.0.0.1:8001")
+    machine.succeed("curl --fail http://127.0.0.1:8001/health")
+
+    machine.wait_for_unit("unittcms-frontend.service")
+    machine.wait_for_open_port(8000)
+    machine.succeed("curl --fail http://127.0.0.1:8000")
+
+    # Ensure the reverse proxy is configured correctly
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(80)
+    machine.succeed("curl --fail http://127.0.0.1")
+    machine.succeed("curl --fail http://127.0.0.1/api")
+    machine.succeed("curl --fail http://127.0.0.1/api/")
+    machine.succeed("curl --fail http://127.0.0.1/api/health")
+  '';
+}
diff --git a/pkgs/by-name/un/unittcms/backend/default.nix b/pkgs/by-name/un/unittcms/backend/default.nix
index eba41d5ce33d..327e1027b260 100644
--- a/pkgs/by-name/un/unittcms/backend/default.nix
+++ b/pkgs/by-name/un/unittcms/backend/default.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   makeBinaryWrapper,
   nodejs_22,
+  nixosTests,
   pname,
   version,
   src,
@@ -50,6 +51,12 @@ buildNpmPackage {
     chmod +x "$out/bin/unittcms-sequelize"
   '';
 
+  passthru = {
+    tests = {
+      inherit (nixosTests) unittcms;
+    };
+  };
+
   meta = {
     description = "Backend of UnitTCMS, an open source test case management system designed for self-hosted use";
     homepage = "https://www.unittcms.org/";
diff --git a/pkgs/by-name/un/unittcms/frontend/default.nix b/pkgs/by-name/un/unittcms/frontend/default.nix
index 5497dd891a5f..6e78906622c2 100644
--- a/pkgs/by-name/un/unittcms/frontend/default.nix
+++ b/pkgs/by-name/un/unittcms/frontend/default.nix
@@ -5,6 +5,7 @@
   nodejs_22,
   inter,
   fira-code,
+  nixosTests,
   pname,
   version,
   src,
@@ -80,6 +81,12 @@ buildNpmPackage {
     runHook postInstall
   '';
 
+  passthru = {
+    tests = {
+      inherit (nixosTests) unittcms;
+    };
+  };
+
   meta = {
     description = "Frontend of UnitTCMS, an open source test case management system designed for self-hosted use";
     homepage = "https://www.unittcms.org/";
