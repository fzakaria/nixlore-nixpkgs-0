From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/tests/podman: add dns test
Date: Fri, 25 Sep 2026 16:09:57 +0000
Message-ID: <566901.patch.97d1692abbdf@nixpkgs.nixlore.dev>
In-Reply-To: <566901@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901/commits/97d1692abbdf70a529022e33438a67bd910fb084
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/podman/default.nix     | 20 --------
 nixos/tests/podman/dns.nix         | 78 ++++++++++++++++++++++++++++++
 pkgs/by-name/po/podman/package.nix |  3 +-
 4 files changed, 81 insertions(+), 21 deletions(-)
 create mode 100644 nixos/tests/podman/dns.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 782908e3a6b5..535adc98e9f4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1521,6 +1521,7 @@ in
   plotinus = runTest ./plotinus.nix;
   pocket-id = runTest ./pocket-id.nix;
   podman = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./podman/default.nix { };
+  podman-dns = runTest ./podman/dns.nix;
   podman-tls-ghostunnel = handleTestOn [
     "aarch64-linux"
     "x86_64-linux"
diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 7862851a65ef..6000318c6e0f 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -47,13 +47,6 @@ import ../make-test-python.nix (
             isNormalUser = true;
           };
         };
-      dns =
-        { pkgs, ... }:
-        {
-          virtualisation.podman.enable = true;
-
-          virtualisation.podman.defaultNetwork.settings.dns_enabled = true;
-        };
       docker =
         { pkgs, ... }:
         {
@@ -96,7 +89,6 @@ import ../make-test-python.nix (
       rootful.wait_for_unit("sockets.target")
       rootful_norunc.wait_for_unit("sockets.target")
       rootless.wait_for_unit("sockets.target")
-      dns.wait_for_unit("sockets.target")
       docker.wait_for_unit("sockets.target")
       docker_compat.wait_for_unit("sockets.target")
       start_all()
@@ -221,18 +213,6 @@ import ../make-test-python.nix (
           )
           rootful.succeed("podman rm journald")
 
-      with subtest("aardvark-dns"):
-          dns.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          dns.succeed(
-              "podman run -d --name=webserver -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8000"
-          )
-          dns.succeed("podman ps | grep webserver")
-          dns.wait_until_succeeds(
-              "podman run --rm --name=client -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg ${pkgs.curl}/bin/curl http://webserver:8000 | grep Testing"
-          )
-          dns.succeed("podman stop webserver")
-          dns.succeed("podman rm webserver")
-
       with subtest("A podman member can use the docker cli"):
           docker.succeed(su_cmd("docker version"))
 
diff --git a/nixos/tests/podman/dns.nix b/nixos/tests/podman/dns.nix
new file mode 100644
index 000000000000..a473030ef8ab
--- /dev/null
+++ b/nixos/tests/podman/dns.nix
@@ -0,0 +1,78 @@
+{ pkgs, lib, ... }:
+{
+  name = "podman-dns";
+
+  meta = {
+    maintainers = lib.teams.podman.members;
+  };
+
+  nodes = {
+    dns_iptables = {
+      virtualisation.podman = {
+        enable = true;
+        defaultNetwork.settings.dns_enabled = true;
+        dns.interfaces = [ "custom" ];
+      };
+
+      networking.firewall.backend = "iptables";
+    };
+    dns_nftables = {
+      virtualisation.podman = {
+        enable = true;
+        defaultNetwork.settings.dns_enabled = true;
+        dns.interfaces = [ "custom" ];
+      };
+
+      networking.firewall.backend = "nftables";
+      networking.nftables.enable = true;
+    };
+    dns_firewalld = {
+      virtualisation.podman = {
+        enable = true;
+        defaultNetwork.settings.dns_enabled = true;
+      };
+
+      networking.firewall.backend = "firewalld";
+      services.firewalld.enable = true;
+      networking.nftables.enable = true;
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    def test_podman(node, network = None, interface = None):
+        network_arg = ""
+        if network is not None:
+            network_arg = f"--network={network}"
+            if interface is None:
+                node.succeed(f"podman network create {network}")
+            else:
+                node.succeed(f"podman network create {network} --interface-name {interface}")
+
+        node.succeed(
+            f"podman run -d {network_arg} --name=webserver -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8000"
+        )
+        node.succeed("podman ps | grep webserver")
+        node.wait_until_succeeds(
+            f"podman run --rm {network_arg} --name=client -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg ${pkgs.curl}/bin/curl http://webserver:8000 | grep Testing"
+        )
+        node.succeed("podman stop webserver")
+        node.succeed("podman rm webserver")
+
+        if network is not None:
+            node.succeed(f"podman network rm {network}")
+
+    for node in machines:
+        node.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+
+        with subtest(f"aardvark-dns on node {node.name} in the default network"):
+            test_podman(node, None)
+
+        with subtest(f"aardvark-dns on node {node.name} in a custom network"):
+            test_podman(node, "custom", "custom")
+
+        with subtest(f"aardvark-dns on node {node.name} in an auto-named network"):
+            test_podman(node, "auto", None)
+  '';
+}
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 985dd2ab9bae..8cf9df059f3e 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -158,9 +158,10 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      inherit (nixosTests) podman;
       # related modules
       inherit (nixosTests)
+        podman
+        podman-dns
         podman-tls-ghostunnel
         ;
       oci-containers-podman = nixosTests.oci-containers.podman;
