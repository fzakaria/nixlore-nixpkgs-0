From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/forgejo.runner: make top-level labels optional
Date: Tue, 03 Mar 2026 20:17:21 +0000
Message-ID: <496325.patch.c4a6813c531a@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325/commits/c4a6813c531ac1b0283b4bf53b1064cc9bdcdb4a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/forgejo-runner.nix | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
index e30986db310b..47e80f419164 100644
--- a/nixos/modules/services/continuous-integration/forgejo-runner.nix
+++ b/nixos/modules/services/continuous-integration/forgejo-runner.nix
@@ -9,7 +9,6 @@
 let
   inherit (lib)
     any
-    attrValues
     concatStringsSep
     escapeShellArg
     hasInfix
@@ -20,7 +19,6 @@ let
     mkIf
     mkOption
     mkPackageOption
-    mkRenamedOptionModule
     nameValuePair
     optionalAttrs
     optionals
@@ -36,12 +34,19 @@ let
 
   settingsFormat = pkgs.formats.yaml { };
 
-  # Empty label strings result in upstream default labels, which require docker.
-  hasDockerScheme =
-    instance: instance.labels == [ ] || any (label: hasInfix ":docker:" label) instance.labels;
-  wantsContainerRuntime = any hasDockerScheme (attrValues cfg.instances);
+  instanceLabels =
+    instance:
+    instance.labels
+    ++ lib.concatMap (connection: connection.labels or [ ]) (
+      lib.attrValues (instance.settings.server.connections or { })
+    );
 
-  hasHostScheme = instance: any (label: hasSuffix ":host" label) instance.labels;
+  hasDockerScheme = labels: any (label: hasInfix ":docker:" label) labels;
+  hasHostScheme = labels: any (label: hasSuffix ":host" label) labels;
+
+  wantsContainerRuntime = any (instance: hasDockerScheme (instanceLabels instance)) (
+    lib.attrValues cfg.instances
+  );
 
   hasDocker = config.virtualisation.docker.enable;
   hasPodman = config.virtualisation.podman.enable;
@@ -110,7 +115,8 @@ in
               };
 
               labels = mkOption {
-                type = nullOr (listOf str);
+                type = listOf str;
+                default = [ ];
                 example = literalExpression ''
                   [
                     # provide a debian base with nodejs for actions
@@ -202,9 +208,10 @@ in
         mkRunnerInstance =
           _: instance:
           let
+            allLabels = instanceLabels instance;
             escapedName = escapeSystemdPath instance.name;
-            wantsContainer = hasDockerScheme instance;
-            wantsHost = hasHostScheme instance;
+            wantsContainer = hasDockerScheme allLabels;
+            wantsHost = hasHostScheme allLabels;
             wantsDocker = wantsContainer && hasDocker;
             wantsPodman = wantsContainer && hasPodman;
             configFile = settingsFormat.generate "forgejo-runner-${escapedName}.yaml" instance.settings;
