From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/discourse: install discourse-console wrapper
Date: Thu, 29 Oct 2026 17:51:20 +0000
Message-ID: <580608.patch.e356c865ba49@nixpkgs.nixlore.dev>
In-Reply-To: <580608@nixpkgs.nixlore.dev>
References: <580608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580608/commits/e356c865ba49d78942c31e0327b63a202a01c55e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some management tasks the discourse rails console is required, so
expose them for root and the discourse user.
---
 nixos/modules/services/web-apps/discourse.nix | 18 ++++++++++++++++++
 nixos/tests/discourse.nix                     |  5 +++++
 2 files changed, 23 insertions(+)

diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
index e5e61b73bac1..e1532fdfbef0 100644
--- a/nixos/modules/services/web-apps/discourse.nix
+++ b/nixos/modules/services/web-apps/discourse.nix
@@ -28,6 +28,23 @@ let
   databaseActuallyCreateLocally = cfg.database.createLocally && cfg.database.host == null;
 
   tlsEnabled = cfg.enableACME || cfg.sslCertificate != null || cfg.sslCertificateKey != null;
+
+  discordConsoleWrapper = pkgs.writeShellApplication {
+    name = "discourse-console";
+    runtimeInputs = with pkgs; [
+      util-linux
+    ];
+    text = ''
+      cd ${cfg.package}/share/discourse
+      exec runuser ${
+        lib.cli.toCommandLineShellGNU { } {
+          user = "discourse";
+          group = "discourse";
+        }
+      } -- ${lib.getExe' cfg.package.rubyEnv "bundle"} \
+         exec rails console -e production
+    '';
+  };
 in
 {
   options = {
@@ -1161,6 +1178,7 @@ in
 
     environment.systemPackages = [
       cfg.package.rake
+      discordConsoleWrapper
     ];
   };
 
diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index ee8bf828038c..149ef755c0fa 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -218,5 +218,10 @@ in
       discourse.succeed(
           'curl -sS -f https://${discourseDomain}/t/$(<topic_id) -H "Accept: application/json" -H "Api-Key: $(<api_key)" -H "Api-Username: system" | jq -e \'if .post_stream.posts[1].cooked == "<p>Test reply.</p>" then true else null end\' '
       )
+
+      with subtest("Test discourse-console wrapper"):
+        discourse.log(discourse.succeed(
+            "echo 'puts UserEmail.find_by(email: \"${nodes.discourse.services.discourse.admin.email}\")&.user&.attributes; exit' | discourse-console"
+        ))
     '';
 }
