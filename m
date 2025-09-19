From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.normalizeHash: improve error reporting
Date: Fri, 19 Sep 2025 12:27:46 +0000
Message-ID: <444328.patch.1044c4d9024e@nixpkgs.nixlore.dev>
In-Reply-To: <444328@nixpkgs.nixlore.dev>
References: <444328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444328/commits/1044c4d9024e316f4ed00a1227a2f1882c5fcf4b
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an optional `fetcher` argument that gets tacked on to error messages
and warnings for better error reporting and easier debugging.
---
 lib/fetchers.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 5bda392127f0..f48cfe7e51fe 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -2,7 +2,7 @@
 { lib }:
 let
   commonH = hashTypes: rec {
-    hashNames = [ "hash" ] ++ hashTypes;
+    hashNames = lib.unique ([ "hash" ] ++ hashTypes);
     hashSet = lib.genAttrs hashNames (lib.const { });
   };
 
@@ -75,7 +75,7 @@ rec {
 
     # Type
     ```
-    normalizeHash :: { hashTypes :: List String, required :: Bool } -> AttrSet -> AttrSet
+    normalizeHash :: { hashTypes :: List String, required :: Bool, fetcher :: String } -> AttrSet -> AttrSet
     ```
 
     # Arguments
@@ -85,10 +85,14 @@ rec {
 
     required
     : whether to throw if no hash was present in the input; otherwise returns the original input, unmodified
+
+    fetcher
+    : the name of the fetcher, possibly with other details such as the URL, for use in error messages and warnings
   */
   normalizeHash =
     {
       hashTypes ? [ "sha256" ],
+      fetcher ? "fetcher",
       required ? true,
     }:
     let
@@ -104,6 +108,7 @@ rec {
         intersectAttrs
         removeAttrs
         optionalAttrs
+        attrNames
         ;
 
       inherit (commonH hashTypes) hashNames hashSet;
@@ -120,9 +125,11 @@ rec {
             hashesAsNVPairs = attrsToList (intersectAttrs hashSet args);
           in
           if hashesAsNVPairs == [ ] then
-            throwIf required "fetcher called without `hash`" null
+            throwIf required "${fetcher} called without a required hash argument (pass one of ${
+              concatMapStringsSep ", " (a: "`${a}`") hashNames
+            })" null
           else if tail hashesAsNVPairs != [ ] then
-            throw "fetcher called with mutually-incompatible arguments: ${
+            throw "${fetcher} called with mutually-incompatible arguments: ${
               concatMapStringsSep ", " (a: a.name) hashesAsNVPairs
             }"
           else
@@ -134,9 +141,13 @@ rec {
         outputHash =
           if h.value == "" then
             let
-              fakeHash = fakeH.${h.name} or (throw "no “fake hash” defined for ${h.name}");
+              fakeHash =
+                fakeH.${h.name}
+                  or (throw "${fetcher}: no “fake hash” defined for hash algorithm ${h.name}; pass in a real hash or try one of ${
+                    concatMapStringsSep ", " (a: "`${a}`") (attrNames fakeH)
+                  }");
             in
-            warn "found empty ${h.name}, assuming '${fakeHash}'" fakeHash
+            warn "${fetcher}: found empty ${h.name}, assuming '${fakeHash}'" fakeHash
           else
             h.value;
       });
