From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/toxvpn: init
Date: Sun, 23 Aug 2026 21:52:05 +0000
Message-ID: <555867.patch.1b0c53c412b6@nixpkgs.nixlore.dev>
In-Reply-To: <555867@nixpkgs.nixlore.dev>
References: <555867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555867/commits/1b0c53c412b6925b8f267bd2654ea6bae8d6bb93
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/toxvpn.nix             | 70 ++++++++++++++++++++++++++++++
 pkgs/by-name/to/toxvpn/package.nix |  3 ++
 3 files changed, 74 insertions(+)
 create mode 100644 nixos/tests/toxvpn.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c604f9f3bc2..89b2db4ac96a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1898,6 +1898,7 @@ in
   tmate-ssh-server = runTest ./tmate-ssh-server.nix;
   tomcat = runTest ./tomcat.nix;
   tor = runTest ./tor.nix;
+  toxvpn = runTest ./toxvpn.nix;
   tpm-ek = handleTest ./tpm-ek { };
   tpm2 = import ./tpm2 { inherit runTest; };
   traccar = runTest ./traccar.nix;
diff --git a/nixos/tests/toxvpn.nix b/nixos/tests/toxvpn.nix
new file mode 100644
index 000000000000..a0f18a5d0320
--- /dev/null
+++ b/nixos/tests/toxvpn.nix
@@ -0,0 +1,70 @@
+{ lib, ... }:
+let
+  mkNode =
+    localip:
+    {
+      pkgs,
+      config,
+      ...
+    }:
+    {
+      virtualisation.vlans = [ 1 ];
+      services.toxvpn = {
+        enable = true;
+        inherit localip;
+      };
+      networking.firewall.allowedUDPPorts = [ config.services.toxvpn.port ];
+      networking.firewall.allowedTCPPorts = [ 8000 ];
+      environment.systemPackages = [ pkgs.socat ];
+    };
+in
+{
+  name = "toxvpn";
+
+  meta.maintainers = with lib.maintainers; [ h7x4 ];
+
+  containers.alice = mkNode "10.0.0.1";
+  containers.bob = mkNode "10.0.0.2";
+
+  testScript =
+    { containers, ... }:
+    let
+      aliceIp = containers.alice.services.toxvpn.localip;
+      bobIp = containers.bob.services.toxvpn.localip;
+    in
+    ''
+      import re
+
+      start_all()
+      alice.wait_for_unit("toxvpn.service")
+      bob.wait_for_unit("toxvpn.service")
+
+      with subtest("Whitelist each other"):
+          alice_status = alice.succeed('socat TEXT:"status\\n" UNIX-CONNECT:/run/toxvpn/control')
+          bob_status = bob.succeed('socat TEXT:"status\\n" UNIX-CONNECT:/run/toxvpn/control')
+
+          alice_id_match = re.search(r"my id is ([0-9a-f]+)", alice_status)
+          bob_id_match = re.search(r"my id is ([0-9a-f]+)", bob_status)
+          assert alice_id_match
+          assert bob_id_match
+
+          alice.succeed(f'socat TEXT:"whitelist {bob_id_match.group(1)}\\n" UNIX-CONNECT:/run/toxvpn/control')
+          bob.succeed(f'socat TEXT:"whitelist {alice_id_match.group(1)}\\n" UNIX-CONNECT:/run/toxvpn/control')
+
+      with subtest("Connect to each other"):
+          alice.wait_until_succeeds('socat TEXT:"list\\n" UNIX-CONNECT:/run/toxvpn/control | grep -q bob')
+          bob.wait_until_succeeds('socat TEXT:"list\\n" UNIX-CONNECT:/run/toxvpn/control | grep -q alice')
+
+          alice.succeed("ping -c 1 ${bobIp}")
+          bob.succeed("ping -c 1 ${aliceIp}")
+
+      with subtest("Send messages to each other"):
+          alice.execute("(socat TCP-LISTEN:8000 OPEN:/tmp/received,creat &) >&2")
+          bob.execute("(socat TCP-LISTEN:8000 OPEN:/tmp/received,creat &) >&2")
+
+          bob.wait_until_succeeds('socat TEXT:"hi\\n" TCP:${aliceIp}:8000')
+          alice.wait_until_succeeds("grep -q hi /tmp/received")
+          alice.wait_until_succeeds('socat TEXT:"hi\\n" TCP:${bobIp}:8000')
+          bob.wait_until_succeeds("grep -q hi /tmp/received")
+    '';
+}
diff --git a/pkgs/by-name/to/toxvpn/package.nix b/pkgs/by-name/to/toxvpn/package.nix
index 59cfb2db0d71..68452402f397 100644
--- a/pkgs/by-name/to/toxvpn/package.nix
+++ b/pkgs/by-name/to/toxvpn/package.nix
@@ -9,6 +9,7 @@
   libcap,
   zeromq,
   systemdLibs,
+  nixosTests,
 }:
 
 stdenv.mkDerivation {
@@ -47,6 +48,8 @@ stdenv.mkDerivation {
   installCheckPhase = "$out/bin/toxvpn -h";
   doInstallCheck = true;
 
+  passthru.tests.nixos = nixosTests.toxvpn;
+
   meta = {
     description = "Powerful tool that allows one to make tunneled point to point connections over Tox";
     homepage = "https://github.com/cleverca22/toxvpn";
