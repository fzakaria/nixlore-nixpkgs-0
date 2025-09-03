From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixDependencies.aws-sdk-cpp: use overrides only; add comments
Date: Wed, 03 Sep 2025 18:59:02 +0000
Message-ID: <439943.patch.2aad5005333d@nixpkgs.nixlore.dev>
In-Reply-To: <439943@nixpkgs.nixlore.dev>
References: <439943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439943/commits/2aad5005333d6d22317a99db9206df7957d0bbb5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/dependencies.nix   | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index 7edd594c487a..ed5a63ce3ecf 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -20,18 +20,19 @@ regular@{
       initialMarkStackSize = 1048576;
     };
 
-    aws-sdk-cpp =
-      (regular.aws-sdk-cpp.override {
-        apis = [
-          "identity-management"
-          "s3"
-          "transfer"
-        ];
-        customMemoryManagement = false;
-      }).overrideAttrs
-        {
-          # only a stripped down version is build which takes a lot less resources to build
-          requiredSystemFeatures = [ ];
-        };
+    aws-sdk-cpp = regular.aws-sdk-cpp.override {
+      # Nix only needs these AWS APIs.
+      apis = [
+        "identity-management"
+        "s3"
+        "transfer"
+      ];
+
+      # Don't use AWS' custom memory management.
+      customMemoryManagement = false;
+
+      # only a stripped down version is built which takes a lot less resources to build
+      requiredSystemFeatures = [ ];
+    };
   };
 }
