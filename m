From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 09 Feb 2026 21:19:04 +0000
Message-ID: <488014.rc2784578725@nixpkgs.nixlore.dev>
In-Reply-To: <488014.rc2783381847@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.rc2783381847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2784578725
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
> @@ -4,47 +4,27 @@
> [...]
>      meta = {
>        maintainers = mkOption {
> -        type = listOfMaintainers;
> +        type =
> +          let
> +            allMaintainers = lib.attrValues lib.maintainers;
> +          in
> +          lib.types.addCheck sourceList (lib.all (v: lib.elem v allMaintainers))

Don't think it's worth optimising, this is just running in CI and takes ~1.3 seconds. I actually wrote code that optimises this, but it only gets it down to ~1.15 seconds. For future reference:

Patch
```patch
diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
index ce37dae03db6..f58e8906b3f8 100644
--- a/modules/generic/meta-maintainers.nix
+++ b/modules/generic/meta-maintainers.nix
@@ -8,23 +8,23 @@ let
     ;
 
   # The resulting value of this type shows where all values were defined
-  sourceList = types.listOf types.raw // {
+  sourceList = key: allowedValues:
+  let
+    lookupTable = lib.groupBy (m: m.${key}) (lib.attrValues allowedValues);
+  in types.listOf types.raw // {
+    check = lib.all (v: v ? ${key} && lookupTable ? ${v.${key}} && lib.any (v': v == v') lookupTable.${v.${key}});
     merge = loc: defs: lib.listToAttrs (lib.map ({ file, value }: lib.nameValuePair file value) defs);
   };
+
 in
 {
   _class = null; # not specific to NixOS
   options = {
     meta = {
       maintainers = mkOption {
-        type =
-          let
-            allMaintainers = lib.attrValues lib.maintainers;
-          in
-          lib.types.addCheck sourceList (lib.all (v: lib.elem v allMaintainers))
-          // {
-            description = "list of lib.maintainers";
-          };
+        type = sourceList "github" lib.maintainers // {
+          description = "list of lib.maintainers";
+        };
         default = [ ];
         example = lib.literalExpression "[ lib.maintainers.alice lib.maintainers.bob ]";
         description = ''
@@ -35,14 +35,9 @@ in
         '';
       };
       teams = mkOption {
-        type =
-          let
-            allTeams = lib.attrValues lib.teams;
-          in
-          lib.types.addCheck sourceList (lib.all (v: lib.elem v allTeams))
-          // {
-            description = "list of lib.teams";
-          };
+        type = sourceList "shortName" lib.teams // {
+          description = "list of lib.teams";
+        };
         default = [ ];
         example = lib.literalExpression "[ lib.teams.acme lib.teams.haskell ]";
         description = ''
```
