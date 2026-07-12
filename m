From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib: restore allowlist and check for unacknowledged builtins
Date: Sun, 12 Jul 2026 15:47:14 +0000
Message-ID: <541081.patch.1075e7dc5563@nixpkgs.nixlore.dev>
In-Reply-To: <541081@nixpkgs.nixlore.dev>
References: <541081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081/commits/1075e7dc556330bbc80501db2784d1aa3a60c30b
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix    | 18 ++++++++++++++++--
 lib/tests/misc.nix | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 982f6762e9d0..751738a98965 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -47,8 +47,7 @@ let
     let
       callLibs = file: import file { lib = self; };
     in
-    builtins
-    // {
+    {
 
       # often used, or depending on very little
       trivial = callLibs ./trivial.nix;
@@ -109,6 +108,21 @@ let
       # flakes
       flakes = callLibs ./flakes.nix;
 
+      inherit (builtins)
+        getContext
+        hasContext
+        convertHash
+        hashString
+        parseDrvName
+        placeholder
+        fromJSON
+        fromTOML
+        toFile
+        toJSON
+        toString
+        toXML
+        tryEval
+        ;
       inherit (self.trivial)
         id
         const
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 4223f517b839..ba6ab507c320 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -5221,4 +5221,39 @@ runTests {
       ))
     ];
   };
+
+  testAllBuiltinsExported = {
+    expr = lib.subtractLists (lib.attrNames lib) (lib.attrNames builtins);
+    expected = lib.intersectLists (lib.attrNames builtins) [
+      "abort"
+      "break"
+      "builtins"
+      "currentSystem"
+      "currentTime"
+      "derivation"
+      "derivationStrict"
+      "false"
+      "fetchGit"
+      "fetchMercurial"
+      "fetchTarball"
+      "fetchTree"
+      "fetchurl"
+      "findFile"
+      "getEnv"
+      "getFlake"
+      "import"
+      "isNull"
+      "langVersion"
+      "nixPath"
+      "nixVersion"
+      "null"
+      "scopedImport"
+      "storeDir"
+      "storePath"
+      "throw"
+      "toPath"
+      "traceVerbose"
+      "true"
+    ];
+  };
 }
