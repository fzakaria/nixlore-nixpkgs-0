From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] check-meta: init type
Date: Sat, 08 Nov 2025 15:15:26 +0000
Message-ID: <459780.patch.9ad80ccaa3ed@nixpkgs.nixlore.dev>
In-Reply-To: <459780@nixpkgs.nixlore.dev>
References: <459780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459780/commits/9ad80ccaa3ede887a2fb936bde50fe10c9dbf57d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 6 ++++++
 pkgs/stdenv/generic/meta-types.nix | 8 ++++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index b99f2531831c..c1611c7dc624 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -27,6 +27,7 @@ let
     isAttrs
     isString
     mapAttrs
+    packageTypes
     ;
 
   inherit (lib.lists)
@@ -363,6 +364,7 @@ let
         any
         listOf
         bool
+        enum
         ;
       platforms = listOf (union [
         str
@@ -439,6 +441,8 @@ let
       isIbusEngine = bool;
       isGutenprint = bool;
 
+      type = listOf (enum (attrNames packageTypes));
+
       # Used for the original location of the maintainer and team attributes to assist with pings.
       maintainersPosition = any;
       teamsPosition = any;
@@ -659,6 +663,8 @@ let
       # or nix-env complains: https://github.com/NixOS/nix/blob/2.18.8/src/nix-env/nix-env.cc#L963
       ${if maintainersPosition == null then null else "maintainersPosition"} = maintainersPosition;
       ${if teamsPosition == null then null else "teamsPosition"} = teamsPosition;
+
+      type = [ ];
     }
     // attrs.meta or { }
     // {
diff --git a/pkgs/stdenv/generic/meta-types.nix b/pkgs/stdenv/generic/meta-types.nix
index a51ae2b12711..f6d991efeeda 100644
--- a/pkgs/stdenv/generic/meta-types.nix
+++ b/pkgs/stdenv/generic/meta-types.nix
@@ -95,4 +95,12 @@ lib.fix (self: {
       name = "union<${concatStringsSep "," (map (t: t.name) types)}>";
       verify = v: any (func: func v) funcs;
     };
+
+  enum =
+    values:
+    assert isList values;
+    {
+      name = "enum<${concatStringsSep "," (map toString values)}>";
+      verify = v: any (i: i == v) values;
+    };
 })
