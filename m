From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet: mark dotnet 8/9 insecure
Date: Sat, 21 Nov 2026 18:05:45 +0000
Message-ID: <591395.patch.4998b4885a80@nixpkgs.nixlore.dev>
In-Reply-To: <591395@nixpkgs.nixlore.dev>
References: <591395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591395/commits/4998b4885a807aec1376917fd1aae1e405f8bcb5
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both are listed as end of support on 10 November 2026.
https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core
---
 .../compilers/dotnet/binary/build-dotnet.nix  | 32 +++++++++++++------
 pkgs/development/compilers/dotnet/default.nix | 10 +++---
 2 files changed, 27 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/binary/build-dotnet.nix b/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
index 73f9af2a0643..c3eb6efd9847 100644
--- a/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
@@ -239,15 +239,27 @@ mkWrapper type (
         binaryBytecode
         binaryNativeCode
       ];
-      knownVulnerabilities =
-        lib.optionals
-          (lib.elem (lib.head (lib.splitVersion version)) [
-            "6"
-            "7"
-          ])
-          [
-            "Dotnet SDK ${version} is EOL, please use 8.0 (LTS) or 9.0 (Current)"
-          ];
-    };
+    }
+    //
+      lib.optionalAttrs
+        (lib.elem (lib.head (lib.splitVersion version)) [
+          "6"
+          "7"
+          "8"
+          "9"
+        ])
+        (
+          let
+            message = "Dotnet SDK ${version} is EOL, please use 10.0 (LTS) or 11.0 (Current)";
+          in
+          {
+            problems.deprecated = {
+              inherit message;
+            };
+            knownVulnerabilities = [
+              message
+            ];
+          }
+        );
   })
 )
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 06a4a5c1125f..fda1f9b4f654 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -110,11 +110,11 @@ makeScopeWithSplicing' {
       in
       lib.optionalAttrs config.allowAliases {
         # EOL
-        sdk_2_1 = throw "Dotnet SDK 2.1 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-        sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-        sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-        sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
-        sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 8.0 (LTS) or 9.0 (Current)";
+        sdk_2_1 = throw "Dotnet SDK 2.1 is EOL, please use 10.0 (LTS) or 11.0 (Current)";
+        sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 10.0 (LTS) or 11.0 (Current)";
+        sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 10.0 (LTS) or 11.0 (Current)";
+        sdk_3_1 = throw "Dotnet SDK 3.1 is EOL, please use 10.0 (LTS) or 11.0 (Current)";
+        sdk_5_0 = throw "Dotnet SDK 5.0 is EOL, please use 10.0 (LTS) or 11.0 (Current)";
       }
       // lib.mergeAttrsList [
         dotnet_6
