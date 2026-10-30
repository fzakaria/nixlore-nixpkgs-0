From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/whisparr: check the whisparr_2 version
Date: Fri, 30 Oct 2026 01:32:27 +0000
Message-ID: <580770.patch.dd8800f5bd15@nixpkgs.nixlore.dev>
In-Reply-To: <580770@nixpkgs.nixlore.dev>
References: <580770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580770/commits/dd8800f5bd150dc0e5fac1a98e089f8d75f473e8
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/whisparr.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/whisparr.nix b/nixos/tests/whisparr.nix
index 8a25d57862cb..99927f5827be 100644
--- a/nixos/tests/whisparr.nix
+++ b/nixos/tests/whisparr.nix
@@ -36,9 +36,20 @@ in
           ping = json.loads(machine.succeed("curl --fail http://localhost:${toString cfg.settings.server.port}/ping"))
           assert ping["status"] == "OK", ping
     ''
-    + lib.optionalString (!isV2) ''
+    + (
+      if isV2 then
+        ''
+          initialize = json.loads(machine.succeed("curl --fail http://localhost:${toString cfg.settings.server.port}/initialize.json"))
+          api_key = initialize["apiKey"]
+        ''
+      else
+        ''
+          api_key = "${cfg.settings.auth.apikey}"
+        ''
+    )
+    + ''
       with subtest("system status reports the packaged version"):
-          status = json.loads(machine.succeed("curl --fail --header 'X-Api-Key: ${cfg.settings.auth.apikey}' http://localhost:${toString cfg.settings.server.port}/api/v3/system/status"))
+          status = json.loads(machine.succeed(f"curl --fail --header 'X-Api-Key: {api_key}' http://localhost:${toString cfg.settings.server.port}/api/v3/system/status"))
           assert status["version"] == "${cfg.package.versionForDotnet}", status
     '';
 }
