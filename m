From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/forgejo.runner: make labels required for settings.server.connections
Date: Tue, 03 Mar 2026 20:17:24 +0000
Message-ID: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325/commits/f7767d001de0cef263b91657e252622159e223d5
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/forgejo-runner.nix        | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
index da3e2ef6bbea..91f314ee0756 100644
--- a/nixos/modules/services/continuous-integration/forgejo-runner.nix
+++ b/nixos/modules/services/continuous-integration/forgejo-runner.nix
@@ -75,7 +75,7 @@ let
     description = ''
       Base URL of your Forgejo instance.
 
-      Can also be specified in `settings.servier.connections`
+      Can also be specified in `settings.server.connections`
     '';
   };
 
@@ -220,11 +220,11 @@ in
             type = types.nullOr (types.either types.str types.path);
             default = null;
             description = ''
+              **DEPRECATED** Replaced by `settings.server.connections`
+
               Path to a file containing only the token that will be used to register
               on start with the the configured Forgejo instance.
 
-              **Deprecated** Replaced by `settings.server.connections`
-
               <https://forgejo.org/docs/latest/admin/actions/registration/>
             '';
           };
@@ -267,7 +267,7 @@ in
                           Path to the Forgejo v15+ pre-registered runner token.
                           Supports a single placeholder: `$CREDENTIALS_DIRECTORY`
 
-                          Can be combined with `instances.<instance>.credentails`
+                          Can be combined with `instances.<instance>.credentials`
 
                           <https://forgejo.org/docs/latest/admin/actions/registration/>
                         '';
@@ -354,6 +354,10 @@ in
             assertion = connection.url != null;
             message = "forgejo.runner.instances.${name_inst}.settings.server.connections.${name} requires `url` to be set.";
           }
+          {
+            assertion = connection.labels != null;
+            message = "forgejo.runner.instances.${name_inst}.settings.server.connections.${name} requires `labels` to be set.";
+          }
           {
             assertion = !(connection ? token);
             message = "forgejo.runner.instances.${name_inst}.settings.server.connections.${name}.token cannot be used, use token_url instead.";
