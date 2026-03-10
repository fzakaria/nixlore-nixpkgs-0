From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-schema-catalog-rs: use toFile instead of passAsFile
Date: Tue, 10 Mar 2026 10:58:17 +0000
Message-ID: <498508.patch.61674b99fc3e@nixpkgs.nixlore.dev>
In-Reply-To: <498508@nixpkgs.nixlore.dev>
References: <498508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498508/commits/61674b99fc3eb420a713819d8e9ca488c3a21948
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../js/json-schema-catalog-rs/test-run.nix    | 39 +++++++++----------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix b/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix
index 0b2cce62e208..5b5a56aaa998 100644
--- a/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix
+++ b/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix
@@ -12,6 +12,23 @@ let
     }
   );
 
+  expectedOutput = builtins.toFile "expected-output" ''
+    {
+      "groups": [
+        {
+          "baseLocation": "/nix/store",
+          "name": "Example Schema",
+          "schemas": [
+            {
+              "id": "https://example.com/example-2.9.json",
+              "location": "${baseNameOf sample}"
+            }
+          ]
+        }
+      ],
+      "name": "Catalog"
+    }
+  '';
 in
 runCommand "json-schema-catalog-rs-test-run"
   {
@@ -19,26 +36,6 @@ runCommand "json-schema-catalog-rs-test-run"
       json-schema-catalog-rs
     ];
     inherit sample;
-    expectedOutput = ''
-      {
-        "groups": [
-          {
-            "baseLocation": "/nix/store",
-            "name": "Example Schema",
-            "schemas": [
-              {
-                "id": "https://example.com/example-2.9.json",
-                "location": "${baseNameOf sample}"
-              }
-            ]
-          }
-        ],
-        "name": "Catalog"
-      }
-    '';
-    passAsFile = [
-      "expectedOutput"
-    ];
   }
   ''
     set -u
@@ -48,7 +45,7 @@ runCommand "json-schema-catalog-rs-test-run"
 
     # Test a simple command
     json-schema-catalog new "$sample" > out.json
-    diff -U3 "$expectedOutputPath" out.json
+    diff -U3 "${expectedOutput}" out.json
 
     touch $out
   ''
