From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-schema-catalog-rs-formats: use more idiomatic formats.json instead of toFile/toJSON
Date: Sat, 11 Apr 2026 15:08:58 +0000
Message-ID: <508997.patch.a276841f672f@nixpkgs.nixlore.dev>
In-Reply-To: <508997@nixpkgs.nixlore.dev>
References: <508997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508997/commits/a276841f672f81f60208be3166b1af789f5cd3e3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also avoids toFile running at eval time.
---
 .../js/json-schema-catalog-rs/test-run.nix       | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix b/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix
index 5b5a56aaa998..416e7f3bccc6 100644
--- a/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix
+++ b/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix
@@ -1,18 +1,18 @@
 {
   json-schema-catalog-rs,
   runCommand,
+  writeText,
+  formats,
 }:
 let
 
-  sample = builtins.toFile "example-schema.json" (
-    builtins.toJSON {
-      "$schema" = "http://json-schema.org/draft-07/schema#";
-      "$id" = "https://example.com/example-2.9.json";
-      "title" = "Example Schema";
-    }
-  );
+  sample = (formats.json { }).generate "example-schema.json" {
+    "$schema" = "http://json-schema.org/draft-07/schema#";
+    "$id" = "https://example.com/example-2.9.json";
+    "title" = "Example Schema";
+  };
 
-  expectedOutput = builtins.toFile "expected-output" ''
+  expectedOutput = writeText "expected-output" ''
     {
       "groups": [
         {
