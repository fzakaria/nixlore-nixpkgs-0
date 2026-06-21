From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/qui: cover the environment-based configuration
Date: Sun, 21 Jun 2026 19:12:50 +0000
Message-ID: <533995.patch.6756269cf4cc@nixpkgs.nixlore.dev>
In-Reply-To: <533995@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995/commits/6756269cf4ccc415d3453f5c75ebf3fdef63b7e1
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/qui.nix | 65 ++++++++++++++++++++++++++++-----------------
 1 file changed, 40 insertions(+), 25 deletions(-)

diff --git a/nixos/tests/qui.nix b/nixos/tests/qui.nix
index cd3cc27f65ce..b258bbb56a0d 100644
--- a/nixos/tests/qui.nix
+++ b/nixos/tests/qui.nix
@@ -1,47 +1,62 @@
 { lib, ... }:
+let
+  inherit (lib) removePrefix;
+in
 
 {
   name = "qui";
   meta.maintainers = with lib.maintainers; [ undefined-landmark ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    let
-      # We create this secret in the Nix store (making it readable by everyone).
-      # DO NOT DO THIS OUTSIDE OF TESTS!!
-      testSecretFile = pkgs.writeText "session_secret" "not-secret";
-    in
-    {
-      services.qui = {
-        enable = true;
-        secretFile = testSecretFile;
-      };
+  nodes.machine = {
+    services.qui.enable = true;
 
+    specialisation = {
       # Use port other than default to test if settings options work.
-      specialisation.settingsPort.configuration = {
-        services.qui = {
-          enable = true;
-          secretFile = testSecretFile;
-          settings.port = 7777;
+      settingsPort.configuration.services.qui.settings.port = 7777;
+
+      # Use a session secret file to test if it propagates to the service.
+      settingsSessionSecretFile.configuration =
+        { config, ... }:
+        let
+          cfg = config.services.qui;
+        in
+        {
+          # This secret lands in the Nix store (making it readable by everyone).
+          # DO NOT DO THIS OUTSIDE OF TESTS!!
+          environment.etc.${removePrefix "/etc/" cfg.settings.sessionSecretFile}.text = "not-secret";
+          services.qui.settings.sessionSecretFile = "/etc/qui/session-secret";
         };
-      };
     };
+  };
 
   testScript =
     { nodes, ... }:
     let
-      settingsPort = "${nodes.machine.system.build.toplevel}/specialisation/settingsPort";
+      inherit (nodes.machine.system.build) toplevel;
     in
     # python
     ''
-      def test_webui(port):
-        machine.wait_for_unit("qui.service")
+      def switch_to_specialisation(s):
+        machine.succeed(f'${toplevel}/specialisation/{s}/bin/switch-to-configuration test')
+
+      def check(port=7476, session_secret=None):
+        machine.wait_for_unit('qui.service')
+
         machine.wait_for_open_port(port)
-        machine.wait_until_succeeds(f"curl --fail http://localhost:{port}")
+        machine.wait_until_succeeds(f'curl --fail http://localhost:{port}')
+
+        credential = '/run/credentials/qui.service/sessionSecretFile'
+        if session_secret:
+          machine.succeed(f'[ "$(cat {credential})" = "{session_secret}" ]')
+        else:
+          machine.fail(f'test -e {credential}')
+
+      check()
 
-      test_webui(7476)
+      switch_to_specialisation('settingsPort')
+      check(port=7777)
 
-      machine.succeed("${settingsPort}/bin/switch-to-configuration test")
-      test_webui(7777)
+      switch_to_specialisation('settingsSessionSecretFile')
+      check(session_secret='not-secret')
     '';
 }
