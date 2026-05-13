From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/bazarr: cover declarative settings
Date: Wed, 13 May 2026 06:11:03 +0000
Message-ID: <519655.patch.106ef2dc482e@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655/commits/106ef2dc482efcaaac290e7d0126558d1fd0b23c
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces the prior smoke-only test with end-to-end coverage of
`services.bazarr.settings`. Two machines exercise the populated and
empty-settings paths; an override subtest mutates `config.yaml` between
stop and start to verify env vars win. The fixture spans every value
type the emitter handles, including `_secret`, and the depth-3
`subsync.checker.*` path. Assertions use case-sensitive direct dict
access so a regression of the case bug from the prior PR iteration fails
fast with a clear path-keyed error.
---
 nixos/tests/bazarr.nix | 99 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 90 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/bazarr.nix b/nixos/tests/bazarr.nix
index 4e6f7fd86663..46d77574b924 100644
--- a/nixos/tests/bazarr.nix
+++ b/nixos/tests/bazarr.nix
@@ -1,7 +1,31 @@
 { lib, ... }:
-
 let
-  port = 42069;
+  apikey = "0123456789abcdef0123456789abcdef";
+  geminiKeys = [
+    "AIzaSyA0000000000000000000000000000000"
+    ''AIzaSyB'"\1111111111111111111111111111''
+  ];
+  radarrApikey = ''fedcba9876543210'"\cba9876543210'';
+  port = 12345;
+
+  expected = {
+    analytics.enabled = false;
+    auth = {
+      inherit apikey;
+      type = null;
+    };
+    general = {
+      inherit port;
+      instance_name = "from-settings";
+    };
+    plex.migration_timestamp = 1700000000.1234567;
+    radarr.apikey = radarrApikey;
+    translator.gemini_keys = geminiKeys;
+    subsync.checker.blacklisted_providers = [
+      "fake-provider-a"
+      "fake-provider-b"
+    ];
+  };
 in
 {
   name = "bazarr";
@@ -11,18 +35,75 @@ in
     diogotcorreia
   ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
+  nodes = {
+    configured = {
+      environment.etc = {
+        "bazarr-apikey".text = apikey;
+        "bazarr-gemini-key-0".text = lib.elemAt geminiKeys 0;
+        "bazarr-gemini-key-1".text = lib.elemAt geminiKeys 1;
+        "bazarr-radarr-apikey".text = radarrApikey;
+      };
       services.bazarr = {
         enable = true;
-        listenPort = port;
+        settings = lib.recursiveUpdate expected {
+          auth.apikey._secret = "/etc/bazarr-apikey";
+          translator.gemini_keys._secret = [
+            "/etc/bazarr-gemini-key-0"
+            "/etc/bazarr-gemini-key-1"
+          ];
+          radarr.apikey._secret = "/etc/bazarr-radarr-apikey";
+        };
       };
     };
 
+    defaults.services.bazarr.enable = true;
+  };
+
   testScript = ''
-    machine.wait_for_unit("bazarr.service")
-    machine.wait_for_open_port(${toString port})
-    machine.succeed("curl --fail http://localhost:${toString port}/")
+    import json
+
+    with open("${lib.toFile "bazarr-expected.json" (lib.toJSON expected)}") as f:
+      expected = json.load(f)
+
+    def assert_subset(expected, actual, path=()):
+      assert (expected_is_dict := isinstance(expected, dict)) == isinstance(actual, dict), (
+        f"{path}: type mismatch (expected {type(expected).__name__}, got {type(actual).__name__})"
+      )
+      if expected_is_dict:
+        for k, v in expected.items():
+          assert_subset(v, actual[k], path + (k,))
+      else:
+        assert expected == actual, f"{path}: expected {expected!r}, got {actual!r}"
+
+    def assert_declared():
+      response = configured.succeed(
+        "curl --fail -H 'X-API-KEY: ${apikey}' http://localhost:${toString port}/api/system/settings"
+      )
+      actual = json.loads(response)
+      assert_subset(expected, actual)
+
+    start_all()
+
+    with subtest("declarative settings reach Bazarr at correct paths"):
+      configured.wait_for_unit("bazarr.service")
+      configured.wait_for_open_port(${toString port})
+      configured.wait_until_succeeds("curl --fail http://localhost:${toString port}/api/system/ping")
+      assert_declared()
+
+    with subtest("declarative settings override conflicting values in on-disk config.yaml"):
+      configured.succeed("systemctl stop bazarr.service")
+      configured.succeed(
+        "sed -i -E 's|^( *instance_name: *)from-settings$|\\1from-disk|' /var/lib/bazarr/config/config.yaml"
+      )
+      configured.succeed("grep -qE '^ *instance_name: *from-disk$' /var/lib/bazarr/config/config.yaml")
+      configured.succeed("systemctl start bazarr.service")
+      configured.wait_for_open_port(${toString port})
+      configured.wait_until_succeeds("curl --fail http://localhost:${toString port}/api/system/ping")
+      assert_declared()
+
+    with subtest("Bazarr starts cleanly with no user-set settings"):
+      defaults.wait_for_unit("bazarr.service")
+      defaults.wait_for_open_port(6767)
+      defaults.wait_until_succeeds("curl --fail http://localhost:6767/api/system/ping")
   '';
 }
