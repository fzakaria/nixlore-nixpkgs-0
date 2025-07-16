From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/k3s: remove usages of with builtins
Date: Wed, 16 Jul 2025 05:11:34 +0000
Message-ID: <425690.patch.c8d099c63a3a@nixpkgs.nixlore.dev>
In-Reply-To: <425690@nixpkgs.nixlore.dev>
References: <425690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425690/commits/c8d099c63a3a3a0de4b135ae579ce5f455c1c1ce
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/k3s/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 54df696d65af..40b387ef6563 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -26,20 +26,19 @@ let
   mkManifestTarget =
     name: if (lib.hasSuffix ".yaml" name || lib.hasSuffix ".yml" name) then name else name + ".yaml";
   # Produces a list containing all duplicate manifest names
-  duplicateManifests =
-    with builtins;
-    lib.intersectLists (attrNames cfg.autoDeployCharts) (attrNames cfg.manifests);
+  duplicateManifests = lib.intersectLists (builtins.attrNames cfg.autoDeployCharts) (
+    builtins.attrNames cfg.manifests
+  );
   # Produces a list containing all duplicate chart names
-  duplicateCharts =
-    with builtins;
-    lib.intersectLists (attrNames cfg.autoDeployCharts) (attrNames cfg.charts);
+  duplicateCharts = lib.intersectLists (builtins.attrNames cfg.autoDeployCharts) (
+    builtins.attrNames cfg.charts
+  );
 
   # Converts YAML -> JSON -> Nix
   fromYaml =
     path:
-    with builtins;
-    fromJSON (
-      readFile (
+    builtins.fromJSON (
+      builtins.readFile (
         pkgs.runCommand "${path}-converted.json" { nativeBuildInputs = [ pkgs.yq-go ]; } ''
           yq --no-colors --output-format json ${path} > $out
         ''
