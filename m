From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] tests/otterwiki: add test
Date: Fri, 05 Sep 2025 20:17:31 +0000
Message-ID: <440513.patch.04d2e13d8320@nixpkgs.nixlore.dev>
In-Reply-To: <440513@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513/commits/04d2e13d832061ef88e701c5af929c6aa4214a84
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/otterwiki.nix             | 40 +++++++++++++++++++++++++++
 pkgs/by-name/ot/otterwiki/package.nix |  2 ++
 3 files changed, 43 insertions(+)
 create mode 100644 nixos/tests/otterwiki.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e3537516dff6..8f0df4c33237 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1226,6 +1226,7 @@ in
   os-prober = handleTestOn [ "x86_64-linux" ] ./os-prober.nix { };
   osquery = handleTestOn [ "x86_64-linux" ] ./osquery.nix { };
   osrm-backend = runTest ./osrm-backend.nix;
+  otterwiki = runTest ./otterwiki.nix;
   outline = runTest ./outline.nix;
   overlayfs = runTest ./overlayfs.nix;
   overseerr = runTest ./overseerr.nix;
diff --git a/nixos/tests/otterwiki.nix b/nixos/tests/otterwiki.nix
new file mode 100644
index 000000000000..4acfd84b79a5
--- /dev/null
+++ b/nixos/tests/otterwiki.nix
@@ -0,0 +1,40 @@
+{ lib, ... }:
+{
+  name = "otterwiki";
+
+  meta = {
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+
+  nodes.machine =
+    { config, ... }:
+    {
+      services.otterwiki.instances."test" = {
+        settings = {
+          SITE_NAME = "My test wiki";
+          READ_ACCESS = "ANONYMOUS";
+        };
+
+        socket = {
+          inherit (config.services.nginx) user group;
+        };
+      };
+
+      services.nginx = {
+        enable = true;
+        recommendedProxySettings = true;
+        virtualHosts."localhost".locations."/" = {
+          proxyPass = "http://unix:${config.services.otterwiki.instances."test".socket.address}";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(80)
+    machine.succeed("curl -sSf localhost | grep -q 'Your Otter Wiki is up and running.'")
+    machine.shutdown()
+  '';
+}
diff --git a/pkgs/by-name/ot/otterwiki/package.nix b/pkgs/by-name/ot/otterwiki/package.nix
index 8b8cebd598c3..58d4d563daf0 100644
--- a/pkgs/by-name/ot/otterwiki/package.nix
+++ b/pkgs/by-name/ot/otterwiki/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
   python3,
   fetchPypi,
 }:
@@ -60,6 +61,7 @@ python.pkgs.buildPythonApplication rec {
     inherit python;
     wsgiModule = "otterwiki.server:app";
     updateScript = nix-update-script { };
+    tests.simple = nixosTests.otterwiki;
   };
 
   meta = {
