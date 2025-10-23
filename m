From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.customisation: makeScope, makeScopeWithSplicing': provide __overriders
Date: Thu, 23 Oct 2025 19:02:16 +0000
Message-ID: <454997.patch.4bd7f344aa3b@nixpkgs.nixlore.dev>
In-Reply-To: <454997@nixpkgs.nixlore.dev>
References: <454997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454997/commits/4bd7f344aa3b82538e181e3f6ebcd2a653b67737
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix |  2 ++
 lib/tests/misc.nix    | 67 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 02a2a956f41c..d63a219e1ae9 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -656,6 +656,7 @@ rec {
         newScope = scope: newScope (self // scope);
         overrideScope = g: makeScope newScope (extends g f);
         packages = f;
+        __overriders = [ "overrideScope" ];
       };
     in
     self;
@@ -774,6 +775,7 @@ rec {
             f = extends g f;
           });
         packages = f;
+        __overriders = [ "overrideScope" ];
       };
     in
     self;
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index da0979756720..d3b88ce3d8c7 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -87,6 +87,7 @@ let
     meta
     mod
     nameValuePair
+    optionalAttrs
     optionalDrvAttr
     optionAttrSetToDocList
     overrideExisting
@@ -4810,16 +4811,19 @@ runTests {
             directory = ./packages-from-directory/scope;
           });
       expected = lib.recurseIntoAttrs {
+        __overriders = [ "overrideScope" ];
         a = "a";
         b = "b";
         # Note: Other files/directories in `./test-data/c/` are ignored and can be
         # used by `package.nix`.
         c = "c";
         my-namespace = lib.recurseIntoAttrs {
+          __overriders = [ "overrideScope" ];
           d = "d";
           e = "e";
           f = "f";
           my-sub-namespace = lib.recurseIntoAttrs {
+            __overriders = [ "overrideScope" ];
             g = "g";
             h = "h";
           };
@@ -4876,6 +4880,69 @@ runTests {
       expected = {
         foo = "foo-value-custom";
         bar = "bar-value-custom";
+
+  # Test if `makeOverridable` correctly handles `result.ovrerrideScope`,
+  # so that `makeScope`-constructed, `callPackageWith`-called scope
+  # won't lose `<scope>.override` after `<scope>.overrideScope` overriding.
+  testMakeOverridableForCallPackageAndScope =
+    let
+      scope-orig = callPackageWith (lib // { a = 3; }) (
+        {
+          callPackagesWith,
+          makeScope,
+          a,
+        }:
+        makeScope callPackagesWith (final: {
+          inherit a;
+          b = 5;
+          c = final.a * final.b;
+        })
+      ) { };
+      scope-os = scope-orig.overrideScope (
+        final: previous: {
+          b = 7;
+        }
+      );
+      scope-os-ov = scope-os.override { a = 11; };
+    in
+    {
+      expr = {
+        scope-orig-a = scope-orig.a;
+        scope-orig-b = scope-orig.b;
+        scope-orig-c = scope-orig.c;
+        scope-orig-has-override = scope-orig ? override;
+        scope-orig-has-overrideScope = scope-orig ? overrideScope;
+      }
+      // optionalAttrs (scope-orig ? overrideScope) {
+        scope-os-a = scope-os.a;
+        scope-os-b = scope-os.b;
+        scope-os-c = scope-os.c;
+        scope-os-has-override = scope-os ? override;
+        scope-os-has-overrideScope = scope-os ? overrideScope;
+      }
+      // optionalAttrs (scope-os ? override) {
+        scope-os-ov-a = scope-os-ov.a;
+        scope-os-ov-b = scope-os-ov.b;
+        scope-os-ov-c = scope-os-ov.c;
+        scope-os-ov-has-override = scope-os-ov ? override;
+        scope-os-ov-has-overrideScope = scope-os-ov ? overrideScope;
+      };
+      expected = rec {
+        scope-orig-a = 3;
+        scope-orig-b = 5;
+        scope-orig-c = scope-orig-a * scope-orig-b;
+        scope-orig-has-override = true;
+        scope-orig-has-overrideScope = true;
+        scope-os-a = scope-orig-a;
+        scope-os-b = 7;
+        scope-os-c = scope-os-a * scope-os-b;
+        scope-os-has-override = true;
+        scope-os-has-overrideScope = true;
+        scope-os-ov-a = 11;
+        scope-os-ov-b = scope-os-b;
+        scope-os-ov-c = scope-os-ov-a * scope-os-ov-b;
+        scope-os-ov-has-override = true;
+        scope-os-ov-has-overrideScope = true;
       };
     };
 
