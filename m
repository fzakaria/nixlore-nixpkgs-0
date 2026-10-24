From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/prowlarr: rewrite custom dataDir test
Date: Sat, 24 Oct 2026 06:55:33 +0000
Message-ID: <578186.patch.af828bc46668@nixpkgs.nixlore.dev>
In-Reply-To: <578186@nixpkgs.nixlore.dev>
References: <578186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578186/commits/af828bc46668c2e9624916cd9f7ff2d5c006bbe6
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prowlarr.nix | 69 ++++++++++++++++++++++------------------
 1 file changed, 38 insertions(+), 31 deletions(-)

diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
index 0800f0cacaa7..7e9a5388f5a4 100644
--- a/nixos/tests/prowlarr.nix
+++ b/nixos/tests/prowlarr.nix
@@ -1,40 +1,47 @@
-{ lib, config, ... }:
-
-{
+{ lib, ... }: {
   name = "prowlarr";
   meta.maintainers = with lib.maintainers; [ connor-grady ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.prowlarr.enable = true;
-      specialisation.customDataDir = {
-        inheritParentConfig = true;
-        configuration.services.prowlarr.dataDir = "/srv/prowlarr";
-      };
+  nodes.machine = {
+    services.prowlarr = {
+      enable = true;
+      settings.auth.apikey = "prowlarrnixostest";
     };
+    specialisation.customDataDir.configuration.services.prowlarr.dataDir = "/srv/prowlarr";
+  };
+
+  testScript = { nodes, ... }: ''
+    import json
 
-  testScript = ''
-    def verify_prowlarr_works():
+    def wait_for_prowlarr():
       machine.wait_for_unit("prowlarr.service")
       machine.wait_for_open_port(9696)
-      response = machine.succeed("curl --fail http://localhost:9696/")
-      assert '<title>Prowlarr</title>' in response, "Login page didn't load successfully"
-      machine.succeed("[ -d /var/lib/prowlarr ]")
-
-    with subtest("Prowlarr starts and responds to requests"):
-      verify_prowlarr_works()
-
-    with subtest("Prowlarr data directory migration works"):
-      machine.systemctl("stop prowlarr.service")
-      machine.succeed("mkdir -p /tmp/prowlarr-migration")
-      machine.succeed("rsync -a -delete /var/lib/prowlarr/ /tmp/prowlarr-migration")
-      machine.succeed("${config.nodes.machine.system.build.toplevel}/specialisation/customDataDir/bin/switch-to-configuration test")
-      machine.wait_for_unit("var-lib-private-prowlarr.mount")
-      machine.succeed("rsync -a -delete /tmp/prowlarr-migration/ /var/lib/prowlarr")
-      machine.systemctl("restart prowlarr.service")
-      # Check that we're using a bind mount when using a non-default dataDir
-      machine.succeed("findmnt /var/lib/private/prowlarr | grep /srv/prowlarr")
-      verify_prowlarr_works()
+      machine.succeed("curl --fail http://localhost:9696/ping")
+
+    def prowlarr_api(path, curl_args=""):
+      return machine.succeed(f"curl --fail --header 'X-Api-Key: ${nodes.machine.services.prowlarr.settings.auth.apikey}' {curl_args} http://localhost:9696/api/v1/{path}")
+
+    with subtest("Prowlarr starts with the default data directory"):
+      wait_for_prowlarr()
+      prowlarr_api("tag", """--json '{"label": "migrated"}'""")
+
+    with subtest("Prowlarr's state moves to a custom data directory"):
+      machine.succeed("systemctl stop prowlarr.service")
+      machine.succeed("mv /var/lib/private/prowlarr /srv/prowlarr")
+      machine.succeed("${nodes.machine.system.build.toplevel}/specialisation/customDataDir/bin/switch-to-configuration test")
+      machine.succeed("systemctl start prowlarr.service")
+      wait_for_prowlarr()
+      machine.succeed("findmnt --noheadings --output SOURCE --mountpoint /var/lib/private/prowlarr | grep -F '[/srv/prowlarr]'")
+      tags = json.loads(prowlarr_api("tag"))
+      assert [tag["label"] for tag in tags] == ["migrated"], "Prowlarr's state did not carry over"
+
+    with subtest("systemd-tmpfiles leaves the custom data directory's ownership alone"):
+      owner = machine.succeed("stat -c %u:%g /srv/prowlarr")
+      machine.succeed("systemd-tmpfiles --create")
+      assert machine.succeed("stat -c %u:%g /srv/prowlarr") == owner, "systemd-tmpfiles changed ownership"
+
+    with subtest("Prowlarr requires its bind mount"):
+      machine.succeed("systemctl stop var-lib-private-prowlarr.mount")
+      machine.fail("systemctl is-active prowlarr.service")
   '';
 }
