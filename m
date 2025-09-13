From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.formats.vimAtoms: init
Date: Sat, 13 Sep 2025 19:54:41 +0000
Message-ID: <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
In-Reply-To: <442722@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722/commits/da23c01b40bb423cff905fec1218aa869188b238
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of `generate` does not prefixed `let ${name} =` because there
are other places formatted results could be injected within Vim scripts.

... Plus the verity of prefixed options of `let` alone makes ideas of
maintaining such things not spark joy; check `:help let` for details.

:warning: Floating point conversion from Nix to Vim script, as well as
Vim's floating point representation, will be a consistent source of
opportunities for frustration.

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 .../development/settings-options.section.md   | 10 +++
 pkgs/pkgs-lib/formats.nix                     | 87 +++++++++++++++++++
 pkgs/pkgs-lib/tests/formats.nix               | 46 ++++++++++
 3 files changed, 143 insertions(+)

diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index 35973153b249..71682984d6fb 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -343,6 +343,16 @@ have a predefined type and string generator already declared under
     and returning a set with TOML-specific attributes `type` and
     `generate` as specified [below](#pkgs-formats-result).
 
+`pkgs.formats.vim` { }
+
+:   A function taking an empty attribute set (for future extensibility)
+    and returning a set with Vim-specific attributes `type` and
+    `generate` as specified [below](#pkgs-formats-result).
+
+    `mkRaw vimCode`
+
+    :   Outputs the given string as raw Vim code
+
 `pkgs.formats.xml` { format ? "badgerfish", withHeader ? true}
 
 :   A function taking an attribute set with values
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index acbc088e28e1..7c7c5e4504cc 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -14,6 +14,8 @@ let
     isFloat
     isInt
     isList
+    isPath
+    isStorePath
     isString
     mapAttrs
     mapAttrsToList
@@ -1025,6 +1027,91 @@ optionalAttrs allowAliases aliases
         ) { };
     };
 
+  vim =
+    { }:
+    let
+      specialType =
+        { value, _vimType }:
+        if _vimType == "raw" then
+          value
+        else
+          abort "formats.vim: should never happen (_vimType = ${_vimType})";
+
+      toVim =
+        value:
+        if value ? _vimType then
+          specialType value
+        else if value == null then
+          "v:null"
+        else if value == true then
+          "v:true"
+        else if value == false then
+          "v:false"
+        else if isInt value || isFloat value then
+          toString value
+        else if isString value then
+          builtins.toJSON value
+        else if isStorePath value then
+          builtins.toJSON (toString value)
+        else if isPath value then
+          builtins.toJSON (toString value)
+        else if isAttrs value then
+          "{${
+            concatStringsSep "," (
+              lib.mapAttrsToList (name: innerValue: ''"${name}":${toVim innerValue}'') value
+            )
+          }}"
+        else if isList value then
+          "[${concatStringsSep "," (map toVim value)}]"
+        else
+          abort "formats.vim: should never happen (value = ${value})";
+    in
+    {
+      type =
+        let
+          valueType =
+            nullOr (oneOf [
+              bool
+              float
+              int
+              path
+              str
+              (attrsOf valueType)
+              (listOf valueType)
+            ])
+            // {
+              description = "Vim value";
+            };
+        in
+        valueType;
+
+      lib = {
+        mkRaw = value: {
+          inherit value;
+          _vimType = "raw";
+        };
+
+        types =
+          let
+            isVimType = type: x: (x._vimType or "") == type;
+
+            rawVim = mkOptionType {
+              name = "rawVim";
+              description = "raw vim";
+              check = isVimType "raw";
+            };
+
+            vimOr = other: either other rawVim;
+          in
+          {
+            inherit rawVim vimOr;
+          }
+          // mapAttrs (_name: type: vimOr type) types;
+      };
+
+      generate = name: value: pkgs.writeText name (toVim value);
+    };
+
   xml =
     {
       format ? "badgerfish",
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 9b1ab396a3fe..bbcb538231fe 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -921,6 +921,52 @@ runBuildTests {
     '';
   };
 
+  vimAtoms = shouldPass rec {
+    format = formats.vim { };
+    input = {
+      attrs.foo = "woot";
+      false = false;
+      float = 3.141001;
+      int = 10;
+      list = [
+        null
+        null
+      ];
+      mixed = [
+        {
+          smallerFloats = [
+            0.133642
+            3.140000
+          ];
+        }
+        input.attrs
+      ];
+      null = null;
+      path = /etc/noop;
+      raw = format.lib.mkRaw "{arg1, arg2 -> arg1 - arg2}";
+      storePath = /nix/store/noop.drv;
+      str = "foo";
+      true = true;
+    };
+    expected =
+      "{"
+      + lib.concatStringsSep "," [
+        ''"attrs":{"foo":"woot"}''
+        ''"false":v:false''
+        ''"float":3.141001''
+        ''"int":10''
+        ''"list":[v:null,v:null]''
+        ''"mixed":[{"smallerFloats":[0.133642,3.140000]},{"foo":"woot"}]''
+        ''"null":v:null''
+        ''"path":"/etc/noop"''
+        ''"raw":{arg1, arg2 -> arg1 - arg2}''
+        ''"storePath":"/nix/store/noop.drv"''
+        ''"str":"foo"''
+        ''"true":v:true''
+      ]
+      + "}";
+  };
+
   badgerfishToXmlGenerate = shouldPass {
     format = formats.xml { };
     input = {
