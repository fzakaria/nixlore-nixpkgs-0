From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] WIP: lib.types.services.modularServiceReference
Date: Tue, 27 Oct 2026 19:28:31 +0000
Message-ID: <579760.patch.10b1a9246f2a@nixpkgs.nixlore.dev>
In-Reply-To: <579760@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760/commits/10b1a9246f2a621e011b2b689e993ef59b3f32a3
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: eveeifyeve <open-source@eveeifyeve.dev>
---
 lib/services/lib.nix   | 10 ++++++++--
 lib/services/types.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 35 insertions(+), 2 deletions(-)
 create mode 100644 lib/services/types.nix

diff --git a/lib/services/lib.nix b/lib/services/lib.nix
index 886c1babc899..f8de1d25ae59 100644
--- a/lib/services/lib.nix
+++ b/lib/services/lib.nix
@@ -6,6 +6,12 @@ let
     showOption
     types
     ;
+  inherit (types) submoduleWith;
+
+  /**
+    Module system types specific to services.
+  */
+  serviceTypes = import ./types.nix { inherit lib; };
 
   flattenMapServicesConfigToList =
     f: loc: config:
@@ -60,7 +66,7 @@ let
     in
     {
       options.services = lib.mkOption {
-        type = lib.types.attrsOf modularServiceConfiguration.serviceSubmodule;
+        type = attrsOf modularServiceConfiguration.serviceSubmodule;
         default = { };
       };
 
@@ -117,7 +123,7 @@ let
       extraRootSpecialArgs ? { },
     }:
     let
-      serviceSubmodule = types.submoduleWith {
+      serviceSubmodule = submoduleWith {
         class = "service";
         modules = baseModules ++ extraRootModules;
         specialArgs = extraRootSpecialArgs;
diff --git a/lib/services/types.nix b/lib/services/types.nix
new file mode 100644
index 000000000000..cfd7b409add4
--- /dev/null
+++ b/lib/services/types.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+
+let
+  inherit (lib) mkOptionType mergeUniqueOption;
+
+  /**
+    The type of a reference to a modular service, used for
+    `identity.sameUser`.
+
+    Any modular service configuration is a valid value: the built-in
+    `absoluteServicePath` option serves as the tag that identifies it as one.
+    This is the same idiom as nixops4's resource reference type, which checks
+    for its `absoluteMemberPath` option.
+  */
+  modularServiceReference = mkOptionType {
+    name = "modular-service-reference";
+    description = "modular service reference";
+    descriptionClass = "noun";
+    check = value: value ? absoluteServicePath;
+    merge = mergeUniqueOption {
+      message = "A modular service reference cannot be merged.";
+    };
+  };
+in
+{
+  inherit modularServiceReference;
+}
