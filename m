From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Mon, 24 Aug 2026 02:24:20 +0000
Message-ID: <524127.rc3840321278@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3671937913@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3671937913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3840321278
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -41,7 +55,61 @@ let
> [...]
> +      checkPrinter =
> +        pname:
> +        assert lib.assertMsg (builtins.any (p: p.name == pname)
> +          cfg.ensurePrinters
> +        ) "printer ${pname} is not specified by config.hardware.printers.ensurePrinters";
> +        pname;
> +    in
> +    map checkPrinter finalList;

@h7x4 done.

I opted for an approach where I have a function lying around that can be called to list the classes referencing any particular printer/class. No extra computation happens unless the function is called, in which case, we have already determined there to be a missing printer/class.

Here is how the error messages look like from my testing:
```
       error:
       Failed assertions:
       - One or more values of `config.hardware.printers.ensureClasses.<name>.classes`
       contained values not present in `config.hardware.printers.ensureClasses`

       Missing classes:
         - `bw-laser` (included in class(es): `Xbw`, `Xlaser`)
         - `bw-inkjet` (included in class(es): `Xbw`, `Xinkjet`)
         - `bw` (included in class(es): `Xbw-laser`)
         - `color-laser` (included in class(es): `Xcolor`, `Xlaser`)
         - `color-inkjet` (included in class(es): `Xcolor`, `Xinkjet`)

       - One or more values of `config.hardware.printers.ensureClasses.<name>.printers`
       contained values not present in `config.hardware.printers.ensurePrinters`

       Missing printers:
         - `p10` (included in class(es): `Xbw`)
         - `p11` (included in class(es): `Xbw`, `Xcolor`)
         - `p4` (included in class(es): `Xbw-inkjet`)
         - `p5` (included in class(es): `Xbw-inkjet`)
         - `p1` (included in class(es): `Xbw-laser`)
         - `p2` (included in class(es): `Xbw-laser`)
         - `p3` (included in class(es): `Xbw-laser`)
         - `p12` (included in class(es): `Xcolor`, `Xlaser`)
         - `p9` (included in class(es): `Xcolor-inkjet`)
         - `p6` (included in class(es): `Xcolor-laser`)
         - `p7` (included in class(es): `Xcolor-laser`)
         - `p8` (included in class(es): `Xcolor-laser`)
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths 'path:.#nixosConfigurations."test".config.system.build.vm' --override-input nixpkgs path:/home/ben/work/nixpkgs' returned non-zero exit status 1.
```
Diff:
```diff
diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index 96b39c1a01e3..5a348665ae10 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -289,6 +289,18 @@ in
         );
         definedClasses = lib.attrNames cfg.ensureClasses;
         missingClasses = lib.subtractLists definedClasses referencedClasses;
+        getReferencingClasses =
+          missingClass:
+          (lib.mapAttrsToList (name: _: "`${name}`") (
+            lib.filterAttrs (
+              _:
+              {
+                classes ? [ ],
+                ...
+              }:
+              builtins.elem missingClass classes
+            ) cfg.ensureClasses
+          ));
       in
       {
         assertion = missingClasses == [ ];
@@ -297,7 +309,9 @@ in
           contained values not present in `config.hardware.printers.ensureClasses`
 
           Missing classes:
-          ${lib.concatMapStringsSep "\n" (p: "  - ${p}") missingClasses}
+          ${lib.concatMapStringsSep "\n" (
+            p: "  - `${p}` (included in class(es): ${lib.concatStringsSep ", " (getReferencingClasses p)})"
+          ) missingClasses}
         '';
       }
     )
@@ -318,6 +332,18 @@ in
         );
         definedPrinters = lib.catAttrs "name" cfg.ensurePrinters;
         missingPrinters = lib.subtractLists definedPrinters referencedPrinters;
+        getReferencingClasses =
+          missingPrinter:
+          (lib.mapAttrsToList (name: _: "`${name}`") (
+            lib.filterAttrs (
+              _:
+              {
+                printers ? [ ],
+                ...
+              }:
+              builtins.elem missingPrinter printers
+            ) cfg.ensureClasses
+          ));
       in
       {
         assertion = missingPrinters == [ ];
@@ -326,7 +352,9 @@ in
           contained values not present in `config.hardware.printers.ensurePrinters`
 
           Missing printers:
-          ${lib.concatMapStringsSep "\n" (p: "  - ${p}") missingPrinters}
+          ${lib.concatMapStringsSep "\n" (
+            p: "  - `${p}` (included in class(es): ${lib.concatStringsSep ", " (getReferencingClasses p)})"
+          ) missingPrinters}
         '';
       }
     )
```
