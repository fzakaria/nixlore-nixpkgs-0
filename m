From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.sylkserver: init
Date: Fri, 21 Nov 2025 06:39:07 +0000
Message-ID: <463656.patch.b943a178fb6b@nixpkgs.nixlore.dev>
In-Reply-To: <463656@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656/commits/b943a178fb6b482a6bf0c00b70b6e87d6b9dba5f
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/sylkserver.nix             | 80 ++++++++++++++++++++++++++
 pkgs/by-name/sy/sylkserver/package.nix | 13 +++++
 3 files changed, 94 insertions(+)
 create mode 100644 nixos/tests/sylkserver.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 40f6d0afbf65..c6782c675e53 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1446,6 +1446,7 @@ in
   swayfx = runTest ./swayfx.nix;
   switchTest = runTest ./switch-test.nix;
   sx = runTest ./sx.nix;
+  sylkserver = runTest ./sylkserver.nix;
   sympa = runTest ./sympa.nix;
   syncthing = runTest ./syncthing/main.nix;
   syncthing-folders = runTest ./syncthing/folders.nix;
diff --git a/nixos/tests/sylkserver.nix b/nixos/tests/sylkserver.nix
new file mode 100644
index 000000000000..68c576bef8f9
--- /dev/null
+++ b/nixos/tests/sylkserver.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  ...
+}:
+
+let
+  ports = {
+    sip = 5060;
+    xmpp = 5269;
+    web = 10888;
+  };
+in
+
+{
+  name = "sylkserver";
+  meta.maintainers = lib.teams.ngi.members;
+
+  nodes.machine =
+    { config, ... }:
+    {
+      services.sylkserver.enable = true;
+
+      services.sylkserver.settings.config.SIP.local_tcp_port = ports.sip;
+      services.sylkserver.settings.config.WebServer.public_port = ports.web;
+      services.sylkserver.settings.xmppgateway.general.local_port = ports.xmpp;
+
+      services.sylkserver.settings.config.SIP.local_ip = "0.0.0.0";
+      services.sylkserver.settings.config.WebServer.hostname = "0.0.0.0";
+      services.sylkserver.settings.xmppgateway.general.local_ip = "0.0.0.0";
+    };
+
+  testScript =
+    { nodes, ... }:
+    # python
+    ''
+      machine.start()
+      machine.wait_for_unit("sylkserver.service")
+      machine.wait_for_open_port(${toString ports.sip})
+
+      machine.wait_for_console_text("Web server listening for requests")
+      machine.succeed("""
+        curl http://0.0.0.0:${toString ports.web} \
+          --fail \
+          --connect-timeout 2
+      """)
+    '';
+
+  # for debugging
+  interactive.sshBackdoor.enable = true;
+  interactive.nodes = {
+    machine =
+      { pkgs, lib, ... }:
+      {
+        imports = [
+          # enable graphical session + users (alice, bob)
+          ./common/x11.nix
+          ./common/user-account.nix
+        ];
+
+        # forward ports from VM to host
+        virtualisation.forwardPorts = lib.mapAttrsToList (_: port: {
+          from = "host";
+          host = { inherit port; };
+          guest = { inherit port; };
+        }) ports;
+
+        services.xserver.enable = true;
+        test-support.displayManager.auto.user = "alice";
+
+        networking.firewall.enable = false;
+
+        # TODO: connect client to server
+        environment.systemPackages = with pkgs; [
+          sylk
+          freetalk
+          pidgin
+        ];
+      };
+  };
+}
diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
index 6b3357f9ecc7..1bc0ecf673b5 100644
--- a/pkgs/by-name/sy/sylkserver/package.nix
+++ b/pkgs/by-name/sy/sylkserver/package.nix
@@ -4,6 +4,7 @@
   python3Packages,
   versionCheckHook,
   fetchpatch2,
+  nixosTests,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -26,6 +27,14 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
+  postPatch = ''
+    # "value must be a string"
+    substituteInPlace \
+      sylk/configuration/__init__.py \
+      sylk/applications/xmppgateway/configuration.py \
+        --replace-fail "host.default_ip" "host.default_ip or '127.0.0.1'"
+  '';
+
   build-system = [ python3Packages.setuptools ];
 
   dependencies = with python3Packages; [
@@ -58,6 +67,10 @@ python3Packages.buildPythonApplication rec {
     done
   '';
 
+  passthru = {
+    tests = nixosTests.sylkserver;
+  };
+
   meta = {
     description = "SIP/XMPP/WebRTC Application Server";
     homepage = "https://sylkserver.com/";
