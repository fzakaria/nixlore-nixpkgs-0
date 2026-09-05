From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pihole-ftl: handle addresses in webserver firewall ports
Date: Sat, 05 Sep 2026 11:26:15 +0000
Message-ID: <560186.patch.a5bfc651c125@nixpkgs.nixlore.dev>
In-Reply-To: <560186@nixpkgs.nixlore.dev>
References: <560186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560186/commits/a5bfc651c12583502847962e61d7df9449ac3364
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extract the port after the final colon before removing suffixes and converting it to an integer. This allows IPv4 and IPv6 bind addresses with openFirewallWebserver.

Extend the dnsmasq test with IPv6 and the firewall option.

Fixes #553000

Assisted-by: Codex (GPT-6 Astra)
---
 nixos/modules/services/networking/pihole-ftl.nix |  2 ++
 nixos/tests/pihole-ftl/dnsmasq.nix               | 10 ++++++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index 2af8d3e5401e..6a3a886ca296 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -471,6 +471,8 @@ in
           (map (
             port:
             lib.pipe port [
+              (lib.splitString ":")
+              lib.last
               (builtins.split "[[:alpha:]]+")
               builtins.head
               lib.toInt
diff --git a/nixos/tests/pihole-ftl/dnsmasq.nix b/nixos/tests/pihole-ftl/dnsmasq.nix
index 66bd9bebb665..cf577c2e99ec 100644
--- a/nixos/tests/pihole-ftl/dnsmasq.nix
+++ b/nixos/tests/pihole-ftl/dnsmasq.nix
@@ -8,13 +8,19 @@ in
     services.pihole-ftl = {
       enable = true;
       useDnsmasqConfig = true;
-      settings.webserver.port = port;
+      openFirewallWebserver = true;
+      settings.webserver.port = "${port},[::]:${port}";
     };
   };
 
   testScript = ''
+    import json
+
     start_all()
     machine.wait_for_unit("pihole-ftl.service")
-    machine.wait_for_open_port(${port})
+    machine.wait_for_open_port(${port}, addr="127.0.0.1")
+    machine.wait_for_open_port(${port}, addr="::1")
+    response = machine.succeed("curl --silent --show-error --globoff http://[::1]:${port}/api/auth")
+    assert "session" in json.loads(response)
   '';
 }
