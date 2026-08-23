From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats.nixConf: clarify & refactor list support
Date: Sun, 23 Aug 2026 00:02:14 +0000
Message-ID: <555552.patch.6a1817fb927c@nixpkgs.nixlore.dev>
In-Reply-To: <555552@nixpkgs.nixlore.dev>
References: <555552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555552/commits/6a1817fb927c4c0cbc045a283bd0f03df3b246a4
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment from the original PR
https://github.com/NixOS/nixpkgs/pull/440438
which states that
"list type has been omitted here as the separator varies"
is not correct in terms of the implementation of nixConf.
The comment suggests looking into the `nix.settings.*` options, but in
the whole `nixos/modules/config/nix.nix` file there is no indication of
a special handling for list values.

Instead, list values are currently "silently" handled by
isConvertibleWithToString & toString.

This commit makes this silent behavior more explicit by updating the
comments on nixConf & extending its type to allow lists as well.

And now as the type from nixConf seemed unused but now looked similar to
the semanticConfType of the nix module, I removed it in favor of
nixConf.type, moving the human-friendly type description to nixConf.
---
 nixos/modules/config/nix.nix    | 43 +++++++++------------------------
 pkgs/pkgs-lib/formats.nix       | 11 ++++++---
 pkgs/pkgs-lib/tests/formats.nix |  5 ++++
 3 files changed, 24 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index 671d0f7865e1..622314fbba9f 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -60,36 +60,17 @@ let
     systemFeatures = "system-features";
   };
 
-  semanticConfType =
-    with types;
-    let
-      confAtom =
-        nullOr (oneOf [
-          bool
-          int
-          float
-          str
-          path
-          package
-        ])
-        // {
-          description = "Nix config atom (null, bool, int, float, str, path or package)";
-        };
-    in
-    attrsOf (either confAtom (listOf confAtom));
-
-  nixConf =
-    (pkgs.formats.nixConf {
-      inherit (cfg)
-        package
-        checkAllErrors
-        checkConfig
-        extraOptions
-        ;
-      inherit (nixPackage) version;
-    }).generate
-      "nix.conf"
-      cfg.settings;
+  nixConfFormat = pkgs.formats.nixConf {
+    inherit (cfg)
+      package
+      checkAllErrors
+      checkConfig
+      extraOptions
+      ;
+    inherit (nixPackage) version;
+  };
+
+  nixConf = nixConfFormat.generate "nix.conf" cfg.settings;
 
   makeNixBuildUser = nr: {
     name = "nixbld${toString nr}";
@@ -210,7 +191,7 @@ in
 
       settings = mkOption {
         type = types.submodule {
-          freeformType = semanticConfType;
+          freeformType = nixConfFormat.type;
 
           options = {
             max-jobs = mkOption {
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index e6fdfff69f21..dda4f6af2041 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -843,6 +843,8 @@ optionalAttrs allowAliases aliases
       lib.mkRaw = mkLuaInline;
     };
 
+  # cannot handle list values not using "space" as a separator
+  # those should be handled in the declarations of nix.settings.*
   nixConf =
     {
       package,
@@ -865,12 +867,13 @@ optionalAttrs allowAliases aliases
             str
             path
             types.package
-          ]);
+          ]) // {
+            description = "Nix config atom (null, bool, int, float, string, path or package)";
+          };
         in
-        attrsOf atomType;
+        attrsOf (either atomType (listOf atomType));
       generate =
         let
-          # note that list type has been omitted here as the separator varies, see `nix.settings.*`
           mkValueString =
             v:
             if v == null then
@@ -888,7 +891,7 @@ optionalAttrs allowAliases aliases
             else if isString v then
               v
             else if strings.isConvertibleWithToString v then
-              toString v
+              toString v # also handles list values, concats with space
             else
               abort "The nix conf value: ${toPretty { } v} can not be encoded";
 
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index ed94634d7fa4..409d657a12a4 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -1090,6 +1090,10 @@ runBuildTests {
       auto-optimise-store = true;
       cores = 0;
       store = "auto";
+      substituters = [
+        "https://alpha.example"
+        "https://beta.example"
+      ];
     };
     # note that null type is hard to test here,
     # as it involves a trailing space our formatter will remove here
@@ -1100,6 +1104,7 @@ runBuildTests {
       auto-optimise-store = true
       cores = 0
       store = auto
+      substituters = https://alpha.example https://beta.example
 
       ignore-try = false
     '';
