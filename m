From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixVersions.nix_2_31: drop
Date: Mon, 19 Oct 2026 21:16:53 +0000
Message-ID: <576127.patch.d68ea5667597@nixpkgs.nixlore.dev>
In-Reply-To: <576127@nixpkgs.nixlore.dev>
References: <576127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576127/commits/d68ea5667597348b5a2707fa64fd26c7875fa331
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 39 ++++++-------------
 .../nix/modular/packaging/components.nix      |  7 +---
 2 files changed, 14 insertions(+), 32 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index abd2596ab0e1..75f541d72e45 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -160,7 +160,6 @@ let
   # but not yet released. Drop this from each version once its next release,
   # which will include the backport, is packaged:
   #
-  # - 2.31: https://github.com/NixOS/nix/pull/16604
   # - 2.34: https://github.com/NixOS/nix/pull/16607
   # - 2.35: https://github.com/NixOS/nix/pull/16608
   windowsPatches = lib.optionals stdenv.hostPlatform.isWindows [
@@ -175,22 +174,6 @@ lib.makeExtensible (
   self:
   (
     {
-      nixComponents_2_31 =
-        (nixDependencies.callPackage ./modular/packages.nix rec {
-          version = "2.31.6";
-          inherit teams;
-          otherSplices = generateSplicesForNixComponents "nixComponents_2_31";
-          src = fetchFromGitHub {
-            owner = "NixOS";
-            repo = "nix";
-            tag = version;
-            hash = "sha256-yAvNBedw4FB+Z5myhfGsnRT8F1QqeEoXGbm7EmTW/Og=";
-          };
-        }).appendPatches
-          windowsPatches;
-
-      nix_2_31 = addTests "nix_2_31" self.nixComponents_2_31.nix-everything;
-
       nixComponents_2_34 =
         (nixDependencies.callPackage ./modular/packages.nix rec {
           version = "2.34.9";
@@ -258,18 +241,20 @@ lib.makeExtensible (
         ) (lib.range 4 23)
       )
       // {
-        nixComponents_2_27 = throw "nixComponents_2_27 has been removed. use nixComponents_2_31.";
-        nixComponents_2_29 = throw "nixComponents_2_29 has been removed. use nixComponents_2_31.";
-        nixComponents_2_30 = throw "nixComponents_2_30 has been removed. use nixComponents_2_31.";
+        nixComponents_2_27 = throw "nixComponents_2_27 has been removed. use nixComponents_2_34.";
+        nixComponents_2_29 = throw "nixComponents_2_29 has been removed. use nixComponents_2_34.";
+        nixComponents_2_30 = throw "nixComponents_2_30 has been removed. use nixComponents_2_34.";
+        nixComponents_2_31 = throw "nixComponents_2_31 has been removed. use nixComponents_2_34.";
         nixComponents_2_32 = throw "nixComponents_2_32 has been removed. use nixComponents_2_34.";
         nixComponents_2_33 = throw "nixComponents_2_33 has been removed. use nixComponents_2_34.";
-        nix_2_24 = throw "nix_2_24 has been removed. use nix_2_31.";
-        nix_2_26 = throw "nix_2_26 has been removed. use nix_2_31.";
-        nix_2_27 = throw "nix_2_27 has been removed. use nix_2_31.";
-        nix_2_25 = throw "nix_2_25 has been removed. use nix_2_31.";
-        nix_2_28 = throw "nix_2_28 has been removed. use nix_2_31.";
-        nix_2_29 = throw "nix_2_29 has been removed. use nix_2_31.";
-        nix_2_30 = throw "nix_2_30 has been removed. use nix_2_31.";
+        nix_2_24 = throw "nix_2_24 has been removed. use nix_2_34.";
+        nix_2_26 = throw "nix_2_26 has been removed. use nix_2_34.";
+        nix_2_27 = throw "nix_2_27 has been removed. use nix_2_34.";
+        nix_2_25 = throw "nix_2_25 has been removed. use nix_2_34.";
+        nix_2_28 = throw "nix_2_28 has been removed. use nix_2_34.";
+        nix_2_29 = throw "nix_2_29 has been removed. use nix_2_34.";
+        nix_2_30 = throw "nix_2_30 has been removed. use nix_2_34.";
+        nix_2_31 = throw "nix_2_31 has been removed. use nix_2_34.";
         nix_2_32 = throw "nix_2_32 has been removed. use nix_2_34.";
         nix_2_33 = throw "nix_2_33 has been removed. use nix_2_34.";
 
diff --git a/pkgs/tools/package-management/nix/modular/packaging/components.nix b/pkgs/tools/package-management/nix/modular/packaging/components.nix
index bb49ce97dd57..7b65d51ff424 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/components.nix
@@ -150,10 +150,7 @@ let
   };
 
   mesonLibraryLayer = finalAttrs: prevAttrs: {
-    # See https://github.com/NixOS/nix/pull/14105 -- enabling this only for Nix 2.32+ as there are
-    # reports of undefined behavior on previous versions. Note that this does //not// use
-    # `finalAttrs.version` in order to avoid infinite recursion.
-    ${if lib.versionOlder version "2.32" then null else "preConfigure"} =
+    preConfigure =
       let
         interpositionFlags = [
           "-fno-semantic-interposition"
@@ -377,7 +374,7 @@ in
   nix-store-tests = callPackage ../src/libstore-tests/package.nix { };
 
   nix-fetchers = callPackage ../src/libfetchers/package.nix { };
-  ${whenAtLeast "2.29pre" "nix-fetchers-c"} = callPackage ../src/libfetchers-c/package.nix { };
+  nix-fetchers-c = callPackage ../src/libfetchers-c/package.nix { };
   nix-fetchers-tests = callPackage ../src/libfetchers-tests/package.nix { };
 
   nix-expr = callPackage ../src/libexpr/package.nix { };
