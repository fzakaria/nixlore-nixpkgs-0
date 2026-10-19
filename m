From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixos/tests/portmaster: add a smoke test with the real package
Date: Mon, 19 Oct 2026 13:09:43 +0000
Message-ID: <575990.patch.64cd08fc0f09@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/64cd08fc0f092daba3ae9eb3e45c7c7fa5307412
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test only used a fake package, so it never started the real
portmaster-core. Add a node that runs the real package offline with a
declarative profile and a non-default API address, and check that the
profile sync succeeds, the API and DNS listeners and the iptables rules
are set up, the log directory is private, and the rules are removed
when the service stops.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 nixos/tests/portmaster.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/tests/portmaster.nix b/nixos/tests/portmaster.nix
index 2369863cb895..f0a0182844ac 100644
--- a/nixos/tests/portmaster.nix
+++ b/nixos/tests/portmaster.nix
@@ -248,6 +248,18 @@ in
     };
   };
 
+  # The real package. The VM has no network, so Portmaster runs without intel data.
+  nodes.real = {
+    environment.systemPackages = [ pkgs.iptables ];
+
+    services.portmaster = {
+      enable = true;
+      # Also checks that the profile sync uses the configured API address.
+      settings."core/listenAddress" = "127.0.0.1:818";
+      profiles.Curl.packages = [ pkgs.curl ];
+    };
+  };
+
   testScript =
     { nodes, ... }:
     let
@@ -257,6 +269,8 @@ in
       nestedDevMode = "${nodes.machine.system.build.toplevel}/specialisation/nestedDevMode";
     in
     ''
+      start_all()
+
       machine.wait_for_unit("portmaster.service")
       machine.wait_for_unit("portmaster-managed-profiles.service")
       machine.succeed("grep -Fx nfnetlink_queue /etc/modules-load.d/nixos.conf")
@@ -329,5 +343,13 @@ in
       machine.succeed("${nestedDevMode}/bin/switch-to-configuration test >&2")
       machine.wait_for_unit("portmaster.service")
       machine.succeed("jq -e '. == {\"core/devMode\": true}' ${stateDir}/config.json")
+
+      real.wait_for_unit("portmaster-managed-profiles.service")
+      real.succeed("ss -lnt | grep -F 127.0.0.1:818")
+      real.wait_until_succeeds("ss -lnu | grep -F 127.0.0.17:53")
+      real.wait_until_succeeds("iptables-save | grep -F -- '-A OUTPUT -j PORTMASTER-INGEST-OUTPUT'")
+      real.succeed("test \"$(stat -c %a /var/lib/portmaster/logs)\" = 700")
+      real.succeed("systemctl stop portmaster.service")
+      real.fail("iptables-save | grep -F PORTMASTER")
     '';
 }
