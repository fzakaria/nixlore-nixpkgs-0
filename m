From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/suricata: fix flakiness
Date: Tue, 08 Sep 2026 14:45:38 +0000
Message-ID: <561291.patch.d15b82377f8e@nixpkgs.nixlore.dev>
In-Reply-To: <561291@nixpkgs.nixlore.dev>
References: <561291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561291/commits/d15b82377f8edbedbfd3cfcdeab8bdb7a1df150b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/suricata.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/suricata.nix b/nixos/tests/suricata.nix
index c79d0799551b..9e56b3f397c7 100644
--- a/nixos/tests/suricata.nix
+++ b/nixos/tests/suricata.nix
@@ -66,14 +66,17 @@
     # check that configuration has been applied correctly with suricatasc
     with subtest("suricata configuration test"):
         ids.wait_for_unit("suricata.service")
-        assert '1' in ids.succeed("suricatasc -c 'iface-list' | ${pkgs.jq}/bin/jq .message.count")
+        ids.wait_for_file("/var/run/suricata/suricata-command.socket")
+        ids.wait_until_succeeds(
+            "suricatasc -c 'iface-list' | ${pkgs.jq}/bin/jq -e '.message.count == 1'"
+        )
 
     # test detection of events based on a static ruleset (output of id command)
     with subtest("suricata rule test"):
         helper.wait_for_unit("nginx.service")
-        ids.wait_for_unit("suricata.service")
-
-        ids.succeed("curl http://192.168.1.1/id/")
-        assert "id check returned root [**] [Classification: Potentially Bad Traffic]" in ids.succeed("tail -n 1 /var/log/suricata/fast.log"), "Suricata didn't detect the output of id comment"
+        ids.wait_until_succeeds(
+            "curl -sSf http://192.168.1.1/id/ && "
+            "grep -qF 'id check returned root [**] [Classification: Potentially Bad Traffic]' /var/log/suricata/fast.log"
+        )
   '';
 }
