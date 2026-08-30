From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/systemd-timesyncd-nscd-dnssec: bind tinydns to loopback
Date: Sun, 30 Aug 2026 15:54:27 +0000
Message-ID: <558091.patch.f2e36babf315@nixpkgs.nixlore.dev>
In-Reply-To: <558091@nixpkgs.nixlore.dev>
References: <558091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558091/commits/f2e36babf315a55a2a82bb5e13674a43a07d44be
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing orders tinydns.service after network-addresses-eth1.service, so
tinydns could start before eth1's address was assigned and fail with
"unable to bind UDP socket".

Assisted-by: Claude:claude-fable-5
---
 nixos/tests/systemd-timesyncd-nscd-dnssec.nix | 23 ++++++-------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/systemd-timesyncd-nscd-dnssec.nix b/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
index b8eebd4443d9..cc4ca5260dfa 100644
--- a/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
+++ b/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
@@ -4,7 +4,7 @@
 # correct time, we need to connect to an NTP server, which usually requires resolving its hostname.
 #
 # This test does the following:
-# - Sets up a DNS server (tinydns) listening on the eth1 ip address, serving .ntp and fake.ntp records.
+# - Sets up a DNS server (tinydns) listening on loopback, serving .ntp and fake.ntp records.
 # - Configures that DNS server as a resolver and enables DNSSEC in systemd-resolved settings.
 # - Configures systemd-timesyncd to use fake.ntp hostname as an NTP server.
 # - Performs a regular DNS lookup, to ensure it fails due to broken DNSSEC.
@@ -13,31 +13,22 @@
 #   server running. For this test to succeed, we only need to ensure that systemd-timesyncd
 #   resolves the IP address of the fake.ntp host.
 
-{ pkgs, ... }:
-
 let
   ntpHostname = "fake.ntp";
   ntpIP = "192.0.2.1";
+  dnsIP = "127.0.0.1";
 in
 {
   name = "systemd-timesyncd-nscd-dnssec";
   nodes.machine =
+    { lib, ... }:
     {
-      pkgs,
-      lib,
-      config,
-      ...
-    }:
-    let
-      eth1IP = (lib.head config.networking.interfaces.eth1.ipv4.addresses).address;
-    in
-    {
-      # Setup a local DNS server for the NTP domain on the eth1 IP address
+      # Setup a local DNS server for the NTP domain on loopback
       services.tinydns = {
         enable = true;
-        ip = eth1IP;
+        ip = dnsIP;
         data = ''
-          .ntp:${eth1IP}
+          .ntp:${dnsIP}
           +.${ntpHostname}:${ntpIP}
         '';
       };
@@ -45,7 +36,7 @@ in
       # Enable systemd-resolved with DNSSEC and use the local DNS as a name server
       services.resolved.enable = true;
       services.resolved.settings.Resolve.DNSSEC = true;
-      networking.nameservers = [ eth1IP ];
+      networking.nameservers = [ dnsIP ];
 
       # Configure systemd-timesyncd to use our NTP hostname
       services.timesyncd.enable = lib.mkForce true;
