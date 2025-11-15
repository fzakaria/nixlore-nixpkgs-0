From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] lib.fetchers.normalizeHash: move assertions down to outputHash and outputHashAlgo values
Date: Sat, 15 Nov 2025 20:12:23 +0000
Message-ID: <462034.patch.dd56e010cf00@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034/commits/dd56e010cf006731fb00e9671b3558b9e4c3f872
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix       | 34 +++++++++++++++++-----------------
 lib/tests/fetchers.nix | 12 +++++++-----
 2 files changed, 24 insertions(+), 22 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 24f257a1f883..5193a2aeb1e9 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -122,29 +122,29 @@ rec {
       args
     else
       let
-        # The argument hash, as a {name, value} pair
-        h =
-          # All hashes passed in arguments (possibly 0 or >1) as a list of {name, value} pairs
-          let
-            hashesAsNVPairs = attrsToList (intersectAttrs hashSet args);
-          in
-          if hashesAsNVPairs == [ ] then
-            if required then throw "fetcher called without `hash`" else null
+        # All hashes passed in arguments (possibly 0 or >1) as a list of {name, value} pairs
+        hashesAsNVPairs = attrsToList (intersectAttrs hashSet args);
+        unspecifiedHash = hashesAsNVPairs == [ ];
+        errorMessage =
+          if unspecifiedHash && required then
+            "fetcher called without `hash`"
           else if length hashesAsNVPairs != 1 then
-            throw "fetcher called with mutually-incompatible arguments: ${
+            "fetcher called with mutually-incompatible arguments: ${
               concatMapStringsSep ", " (a: a.name) hashesAsNVPairs
             }"
           else
-            head hashesAsNVPairs;
+            null;
+        # The argument hash, as a {name, value} pair
+        h = head hashesAsNVPairs;
       in
       removeAttrs args hashNames
-      // (optionalAttrs (h != null) {
-        outputHashAlgo = if h.name == "hash" then null else h.name;
-        outputHash =
-          if h.value == "" then
-            fakeH.${h.name} or (throw "no “fake hash” defined for ${h.name}")
-          else
-            h.value;
+      // (optionalAttrs (required || !unspecifiedHash) {
+        outputHashAlgo = lib.throwIf (errorMessage != null) errorMessage (
+          if h.name == "hash" then null else h.name
+        );
+        outputHash = lib.throwIf (errorMessage != null) errorMessage (
+          if h.value == "" then fakeH.${h.name} or (throw "no “fake hash” defined for ${h.name}") else h.value
+        );
       });
 
   /**
diff --git a/lib/tests/fetchers.nix b/lib/tests/fetchers.nix
index c36da35673a7..f1dfa9f8d989 100644
--- a/lib/tests/fetchers.nix
+++ b/lib/tests/fetchers.nix
@@ -89,10 +89,10 @@ let
       };
     };
 
-    "test${n}RejectsSha1ByDefault" = testingThrow (f { } { sha1 = ""; });
-    "test${n}RejectsSha512ByDefault" = testingThrow (f { } { sha512 = ""; });
+    "test${n}RejectsSha1ByDefault" = testingThrow (f { } { sha1 = ""; }).outputHash;
+    "test${n}RejectsSha512ByDefault" = testingThrow (f { } { sha512 = ""; }).outputHash;
 
-    "test${n}ThrowsOnMissing" = testingThrow (f { } { gibi = false; });
+    "test${n}ThrowsOnMissing" = testingThrow (f { } { gibi = false; }).outputHash;
   };
 in
 runTests (unionOfDisjoints [
@@ -159,7 +159,9 @@ runTests (unionOfDisjoints [
       };
     };
 
-    testRejectsMissingHashArg = testingThrow (withNormalizedHash { } ({ outputHashAlgo }: { }));
-    testRejectsMissingAlgoArg = testingThrow (withNormalizedHash { } ({ outputHash }: { }));
+    testRejectsMissingHashArg =
+      testingThrow
+        (withNormalizedHash { } ({ outputHashAlgo }: { })).outputHash;
+    testRejectsMissingAlgoArg = testingThrow (withNormalizedHash { } ({ outputHash }: { })).outputHash;
   }
 ])
