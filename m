From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aliases: adjust warnings
Date: Wed, 29 Oct 2025 07:06:28 +0000
Message-ID: <456527.c3460121431@nixpkgs.nixlore.dev>
In-Reply-To: <456527@nixpkgs.nixlore.dev>
References: <456527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456527#issuecomment-3460121431
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
evaluation warning: 'buildPlatform' has been renamed to/replaced by 'stdenv.buildPlatform'
error:
       … while evaluating the attribute 'tests'

       … while evaluating the attribute 'top-level'

       … while evaluating the attribute 'platformEquality'

       … from call site
         at /home/zowoq/outpaths.nix:40:6:
           39|   tweak = lib.mapAttrs
           40|     (name: val:
             |      ^
           41|       if name == "recurseForDerivations" then true

       … while calling anonymous lambda
         at /home/zowoq/outpaths.nix:40:12:
           39|   tweak = lib.mapAttrs
           40|     (name: val:
             |            ^
           41|       if name == "recurseForDerivations" then true

       … while evaluating a branch condition
         at /home/zowoq/outpaths.nix:42:12:
           41|       if name == "recurseForDerivations" then true
           42|       else if lib.isAttrs val && val.type or null != "derivation"
             |            ^
           43|               then recurseIntoAttrs (tweak val)

       … in the left operand of the AND (&&) operator
         at /home/zowoq/outpaths.nix:42:31:
           41|       if name == "recurseForDerivations" then true
           42|       else if lib.isAttrs val && val.type or null != "derivation"
             |                               ^
           43|               then recurseIntoAttrs (tweak val)

       … while calling the 'isAttrs' builtin
         at /home/zowoq/outpaths.nix:42:15:
           41|       if name == "recurseForDerivations" then true
           42|       else if lib.isAttrs val && val.type or null != "derivation"
             |               ^
           43|               then recurseIntoAttrs (tweak val)

       … while calling anonymous lambda
         at /home/zowoq/nixpkgs/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … while evaluating a branch condition
         at /home/zowoq/nixpkgs/lib/attrsets.nix:1189:11:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |           ^
         1190|         );

       … in the left operand of the AND (&&) operator
         at /home/zowoq/nixpkgs/lib/attrsets.nix:1189:28:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                            ^
         1190|         );

       … while calling the 'isAttrs' builtin
         at /home/zowoq/nixpkgs/lib/attrsets.nix:1189:14:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |              ^
         1190|         );

       … while calling anonymous lambda
         at /home/zowoq/nixpkgs/pkgs/top-level/release-lib.nix:212:13:
          211|     mapAttrs (
          212|       name: value:
             |             ^
          213|       if isDerivation value then

       … while evaluating a branch condition
         at /home/zowoq/nixpkgs/pkgs/top-level/release-lib.nix:213:7:
          212|       name: value:
          213|       if isDerivation value then
             |       ^
          214|         f value

       … from call site
         at /home/zowoq/nixpkgs/pkgs/top-level/release-lib.nix:213:10:
          212|       name: value:
          213|       if isDerivation value then
             |          ^
          214|         f value

       … while calling 'isDerivation'
         at /home/zowoq/nixpkgs/lib/attrsets.nix:1413:18:
         1412|   */
         1413|   isDerivation = value: value.type or null == "derivation";
             |                  ^
         1414|

       … in the condition of the assert statement
         at /home/zowoq/nixpkgs/pkgs/test/top-level/default.nix:64:5:
           63|     in
           64|     assert lib.all (p: p.buildPlatform == p.hostPlatform) pkgsLocal;
             |     ^
           65|     assert lib.all (p: p.buildPlatform != p.hostPlatform) pkgsCross;

       … while calling the 'all' builtin
         at /home/zowoq/nixpkgs/pkgs/test/top-level/default.nix:64:12:
           63|     in
           64|     assert lib.all (p: p.buildPlatform == p.hostPlatform) pkgsLocal;
             |            ^
           65|     assert lib.all (p: p.buildPlatform != p.hostPlatform) pkgsCross;

       … while calling anonymous lambda
         at /home/zowoq/nixpkgs/pkgs/test/top-level/default.nix:64:21:
           63|     in
           64|     assert lib.all (p: p.buildPlatform == p.hostPlatform) pkgsLocal;
             |                     ^
           65|     assert lib.all (p: p.buildPlatform != p.hostPlatform) pkgsCross;

       error: attempt to call something which is not a function but a string: "system"

```

```diff
diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index a5b44afb8522..e713b617f8dd 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -61,7 +61,7 @@ lib.recurseIntoAttrs {
       pkgsLocal = map nixpkgsFun configsLocal;
       pkgsCross = map nixpkgsFun configsCross;
     in
-    assert lib.all (p: p.buildPlatform == p.hostPlatform) pkgsLocal;
-    assert lib.all (p: p.buildPlatform != p.hostPlatform) pkgsCross;
+    assert lib.all (p: p.stdenv.buildPlatform == p.stdenv.hostPlatform) pkgsLocal;
+    assert lib.all (p: p.stdenv.buildPlatform != p.stdenv.hostPlatform) pkgsCross;
     pkgs.emptyFile;
 }

```
