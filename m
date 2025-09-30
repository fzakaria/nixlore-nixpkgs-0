From: "Nina Fromm" <nina.fromm@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/bird-lg: init
Date: Tue, 30 Sep 2025 12:22:11 +0000
Message-ID: <447460.patch.40af8b4641fb@nixpkgs.nixlore.dev>
In-Reply-To: <447460@nixpkgs.nixlore.dev>
References: <447460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447460/commits/40af8b4641fbc15c794bc4e34d691c5572c67696
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/bird-lg.nix             | 85 +++++++++++++++++++++++++++++
 pkgs/by-name/bi/bird-lg/package.nix |  4 ++
 3 files changed, 90 insertions(+)
 create mode 100644 nixos/tests/bird-lg.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d8971bd745e3..ef1611da759f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -280,6 +280,7 @@ in
     _module.args.compression = "xz";
   };
   bind = runTest ./bind.nix;
+  bird-lg = runTest ./bird-lg.nix;
   bird2 = import ./bird.nix {
     inherit runTest;
     package = pkgs.bird2;
diff --git a/nixos/tests/bird-lg.nix b/nixos/tests/bird-lg.nix
new file mode 100644
index 000000000000..2064738a6add
--- /dev/null
+++ b/nixos/tests/bird-lg.nix
@@ -0,0 +1,85 @@
+{ pkgs, lib, ... }:
+
+let
+  format = pkgs.formats.json { };
+  apiCalls = {
+    serverList = format.generate "serverList.json" {
+      servers = [ ];
+      type = "server_list";
+      args = "";
+    };
+    listProtocols = format.generate "listProtocols.json" {
+      servers = [ "localhost" ];
+      type = "summary";
+      args = "";
+    };
+    tracerouteLocalhost = format.generate "tracerouteLocalhost.json" {
+      servers = [ "localhost" ];
+      type = "traceroute";
+      args = "127.0.0.1";
+    };
+  };
+in
+{
+  name = "bird-lg";
+  meta = {
+    maintainers = [
+      lib.maintainers.e1mo
+    ];
+  };
+
+  containers.machine = {
+    environment.systemPackages = with pkgs; [ jq ];
+    services.bird-lg = {
+      proxy = {
+        enable = true;
+        birdSocket = "/var/run/bird/bird.ctl";
+        listenAddresses = [
+          "127.0.0.1:8000"
+          "127.0.0.1:8001"
+        ];
+      };
+      frontend = {
+        enable = true;
+        servers = [
+          "localhost"
+          "does-not-exist"
+        ];
+        domain = "localhost";
+        listenAddresses = [
+          "127.0.0.1:5000"
+          "127.0.0.1:5001"
+        ];
+      };
+    };
+    services.bird = {
+      enable = true;
+      config = ''
+        router id 10.0.0.1;
+
+        protocol ospf v3 ospf4 {
+          area 0 {};
+        }
+        protocol ospf v3 ospf6 {
+          area 0 {};
+        }
+      '';
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("bird-lg-frontend.service")
+    machine.wait_for_unit("bird-lg-proxy.service")
+    machine.wait_for_open_port(8000)
+    machine.wait_for_open_port(8001)
+
+    machine.succeed("curl -f http://localhost:8000/bird?q=show+protocols")
+    machine.succeed("curl -f http://localhost:8001/bird?q=show+protocols")
+    machine.succeed("curl -f --json @${apiCalls.tracerouteLocalhost} http://localhost:5000/api/ | jq -e '.result[0].data' | grep 'traceroute to'")
+    machine.succeed("curl -f --json @${apiCalls.tracerouteLocalhost} http://localhost:5001/api/ | jq -e '.result[0].data' | grep 'traceroute to'")
+    machine.succeed("curl -f --json @${apiCalls.serverList} http://localhost:5000/api/ | grep localhost | grep 'does-not-exist' ")
+    machine.succeed("curl -f --json @${apiCalls.listProtocols} http://localhost:5000/api/ | grep 'ospf4' | grep 'ospf6'")
+  '';
+}
diff --git a/pkgs/by-name/bi/bird-lg/package.nix b/pkgs/by-name/bi/bird-lg/package.nix
index 5e3b73e76218..623717d7c364 100644
--- a/pkgs/by-name/bi/bird-lg/package.nix
+++ b/pkgs/by-name/bi/bird-lg/package.nix
@@ -4,6 +4,7 @@
   lib,
   nix-update-script,
   symlinkJoin,
+  nixosTests,
 }:
 let
   generic =
@@ -59,6 +60,9 @@ symlinkJoin {
   ];
   passthru = {
     inherit bird-lg-frontend bird-lg-proxy;
+    tests = {
+      basic-functionality = nixosTests.bird-lg;
+    };
     updateScript = nix-update-script {
       extraArgs = [
         "--subpackage"
