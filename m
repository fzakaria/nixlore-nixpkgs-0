From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixDependencies: disable updateScripts for overridden dependencies
Date: Sun, 19 Oct 2025 09:57:40 +0000
Message-ID: <453491.patch.50e818303907@nixpkgs.nixlore.dev>
In-Reply-To: <453491@nixpkgs.nixlore.dev>
References: <453491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453491/commits/50e8183039079cecd27bbf0de0fe3cf00c7b41ca
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/dependencies.nix   | 51 +++++++++++--------
 1 file changed, 29 insertions(+), 22 deletions(-)

diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index ed5a63ce3ecf..bc7e4400d647 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -7,32 +7,39 @@ regular@{
 }:
 
 {
+  # Remove updateScript from a package to prevent redundant updates.
+  removeUpdateScript = pkg: lib.removeAttrs pkg [ "updateScript" ];
+
   scopeFunction = scope: {
-    boehmgc = regular.boehmgc.override {
-      enableLargeConfig = true;
+    boehmgc = removeUpdateScript (
+      regular.boehmgc.override {
+        enableLargeConfig = true;
 
-      # Increase the initial mark stack size to avoid stack overflows, since these inhibit parallel
-      # marking (see `GC_mark_some()` in `mark.c`).
-      #
-      # Run Nix with `GC_PRINT_STATS=1` set to see if the mark stack is too small.
-      # Look for messages such as `Mark stack overflow`, `No room to copy back mark stack`, and
-      # `Grew mark stack to ... frames`.
-      initialMarkStackSize = 1048576;
-    };
+        # Increase the initial mark stack size to avoid stack overflows, since these inhibit parallel
+        # marking (see `GC_mark_some()` in `mark.c`).
+        #
+        # Run Nix with `GC_PRINT_STATS=1` set to see if the mark stack is too small.
+        # Look for messages such as `Mark stack overflow`, `No room to copy back mark stack`, and
+        # `Grew mark stack to ... frames`.
+        initialMarkStackSize = 1048576;
+      }
+    );
 
-    aws-sdk-cpp = regular.aws-sdk-cpp.override {
-      # Nix only needs these AWS APIs.
-      apis = [
-        "identity-management"
-        "s3"
-        "transfer"
-      ];
+    aws-sdk-cpp = removeUpdateScript (
+      regular.aws-sdk-cpp.override {
+        # Nix only needs these AWS APIs.
+        apis = [
+          "identity-management"
+          "s3"
+          "transfer"
+        ];
 
-      # Don't use AWS' custom memory management.
-      customMemoryManagement = false;
+        # Don't use AWS' custom memory management.
+        customMemoryManagement = false;
 
-      # only a stripped down version is built which takes a lot less resources to build
-      requiredSystemFeatures = [ ];
-    };
+        # only a stripped down version is built which takes a lot less resources to build
+        requiredSystemFeatures = [ ];
+      }
+    );
   };
 }
