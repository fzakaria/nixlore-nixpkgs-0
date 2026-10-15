From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/dnscache: boot and resolve via a local authoritative
Date: Thu, 15 Oct 2026 03:00:38 +0000
Message-ID: <574229.patch.bb25e4297292@nixpkgs.nixlore.dev>
In-Reply-To: <574229@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229/commits/bb25e4297292df6a5780cd53c6ad47a1865b1f03
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/dnscache.nix           | 33 ++++++++++++++++++++++++++++++
 pkgs/by-name/dj/djbdns/package.nix |  1 +
 3 files changed, 35 insertions(+)
 create mode 100644 nixos/tests/dnscache.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7041a73ad458..08cdb211da54 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -564,6 +564,7 @@ in
     _module.args.package = pkgs.discourseAllPlugins;
   };
   distccd = runTest ./distccd.nix;
+  dnscache = runTest ./dnscache.nix;
   dnscrypt-proxy = runTestOn [ "x86_64-linux" ] ./dnscrypt-proxy.nix;
   dnsdist = import ./dnsdist.nix { inherit pkgs runTest; };
   doas = runTest ./doas.nix;
diff --git a/nixos/tests/dnscache.nix b/nixos/tests/dnscache.nix
new file mode 100644
index 000000000000..683f1f11edd6
--- /dev/null
+++ b/nixos/tests/dnscache.nix
@@ -0,0 +1,33 @@
+{ ... }:
+{
+  name = "dnscache";
+
+  # Point dns cache at a local tinydns server.
+  nodes.machine = {
+    services.tinydns = {
+      enable = true;
+      ip = "127.0.0.2";
+      data = ''
+        .example.com:127.0.0.2
+        +www.example.com:1.2.3.4:300
+      '';
+    };
+
+    services.dnscache = {
+      enable = true;
+      ip = "127.0.0.1";
+      # postBuild writes the authoritative server for example.com into the
+      # chroot root. A successful lookup therefore proves both that dnscache
+      # resolves and that postBuild is used.
+      postBuild = ''
+        echo 127.0.0.2 > "$out/servers/example.com"
+      '';
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("tinydns.service")
+    machine.wait_for_unit("dnscache.service")
+    machine.wait_until_succeeds("DNSCACHEIP=127.0.0.1 dnsqr a www.example.com | grep -F 1.2.3.4")
+  '';
+}
diff --git a/pkgs/by-name/dj/djbdns/package.nix b/pkgs/by-name/dj/djbdns/package.nix
index 252f240d3019..f88e66bfb02e 100644
--- a/pkgs/by-name/dj/djbdns/package.nix
+++ b/pkgs/by-name/dj/djbdns/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation {
 
   passthru.tests = {
     tinydns = nixosTests.tinydns;
+    dnscache = nixosTests.dnscache;
   };
 
   meta = {
