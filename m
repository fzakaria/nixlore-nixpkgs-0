From: "Harish Rajagopal" <harish.rajagopals@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/crowdsec: Add missing option descriptions
Date: Tue, 09 Sep 2025 22:20:43 +0000
Message-ID: <441602.patch.7c7747206c69@nixpkgs.nixlore.dev>
In-Reply-To: <441602@nixpkgs.nixlore.dev>
References: <441602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441602/commits/7c7747206c696cbc231bef5c161fe6d97eec72ad
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 9c498fc16e37..7c1c2752006b 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -170,6 +170,11 @@ in
                 };
               };
             };
+            description = ''
+              The set of parser specifications.
+
+              See <https://docs.crowdsec.net/docs/parsers/intro> for details.
+            '';
             default = { };
           };
           postOverflows = lib.mkOption {
@@ -198,6 +203,11 @@ in
                 };
               };
             };
+            description = ''
+              The set of Postoverflows specifications.
+
+              See <https://docs.crowdsec.net/docs/next/log_processor/parsers/intro#postoverflows> for details.
+            '';
             default = { };
           };
           contexts = lib.mkOption {
@@ -306,6 +316,9 @@ in
           };
           patterns = lib.mkOption {
             type = lib.types.listOf lib.types.package;
+            description = ''
+              A list of files containing custom grok patterns.
+            '';
             default = [ ];
             example = lib.literalExpression ''
               [ (pkgs.writeTextDir "custom_service_logs" (builtins.readFile ./custom_service_logs)) ]
@@ -313,6 +326,9 @@ in
           };
         };
       };
+      description = ''
+        The configuration for a crowdsec security engine.
+      '';
       default = { };
     };
 
@@ -473,6 +489,9 @@ in
           };
         };
       };
+      description = ''
+        Set of various configuration attributes
+      '';
     };
   };
   config =
