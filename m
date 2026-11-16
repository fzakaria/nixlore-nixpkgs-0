From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] pkgs/fetchurl: inline hash filtering into individual conditions
Date: Mon, 16 Nov 2026 14:53:08 +0000
Message-ID: <589054.patch.0e17df8a45aa@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/0e17df8a45aaff588554710066fe475711968f39
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This method is obviously uglier, but it's a very meaningful performance
uplift.
---
 pkgs/build-support/fetchurl/default.nix | 36 ++++++++++++-------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 94f2d02cdbd8..5995be6f0d69 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -237,46 +237,44 @@ lib.extendMkDerivation {
           throw "fetchurl requires either `url` or `urls` to be set: ${lib.generators.toPretty { } args}"
       );
 
+      # If any hash is set, ensure all the others aren't set. Make sure that each
+      # condition includes all 5 hash types!
       hash_ =
-        if
-          length (
-            filter (s: s != "") [
-              hash
-              outputHash
-              sha1
-              sha256
-              sha512
-            ]
-          ) > 1
-        then
-          throw "multiple hashes passed to fetchurl: ${lib.generators.toPretty { } urls_}"
-        else
-
-        if hash != "" then
+        if hash != "" && (outputHash == "" && sha1 == "" && sha256 == "" && sha512 == "") then
           {
             outputHashAlgo = null;
             outputHash = hash;
           }
-        else if outputHash != "" then
+        else if outputHash != "" && (hash == "" && sha1 == "" && sha256 == "" && sha512 == "") then
           if outputHashAlgo != "" then
             { inherit outputHashAlgo outputHash; }
           else
             throw "fetchurl was passed outputHash without outputHashAlgo: ${lib.generators.toPretty { } urls_}"
-        else if sha512 != "" then
+        else if sha512 != "" && (hash == "" && outputHash == "" && sha1 == "" && sha256 == "") then
           {
             outputHashAlgo = "sha512";
             outputHash = sha512;
           }
-        else if sha256 != "" then
+        else if sha256 != "" && (hash == "" && outputHash == "" && sha1 == "" && sha512 == "") then
           {
             outputHashAlgo = "sha256";
             outputHash = sha256;
           }
-        else if sha1 != "" then
+        else if sha1 != "" && (hash == "" && outputHash == "" && sha256 == "" && sha512 == "") then
           {
             outputHashAlgo = "sha1";
             outputHash = sha1;
           }
+        else if
+          filter (s: s != "") [
+            hash
+            outputHash
+            sha1
+            sha256
+            sha512
+          ] != [ ]
+        then
+          throw "multiple hashes passed to fetchurl: ${lib.generators.toPretty { } urls_}"
         else if cacert != null then
           {
             outputHashAlgo = null;
