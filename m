From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 29 Jul 2026 07:26:54 +0000
Message-ID: <524127.rc3671937913@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3671937913
X-GitHub-Login: h7x4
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

I think this implementation would cause infinite recursion on a cycle when it doesn't really need to. There exists a lib function `writeTextClosure` which can be used for dependency traversal and which also handles cycles. The naming is a bit weird becuase it was written with ordering of dependent strings in mind, but it is very well suited for this task.
```nix
getPrinters = class:
  lib.uniqueStrings (
    lib.concatLists (
      lib.writeTextClosure (
        lib.mapAttrs (_: { classes, printers, ... }: {
          deps = classes;
          text = printers;
        }) cfg.ensureClasses
      ) [ class ]
    )
  );
```
The code might get less convoluted if you move the assertions to the `assertions` module option. Aggregating the errors is also a bit more friendly, so the user wouldn't get another yet another eval one recursion level deeper after fixing the previous one.
```nix
config.assertions = lib.mkIf config.services.printing.enable [
  (let
    expectedClasses = lib.uniqueStrings (lib.concatLists (lib.catAttrs "classes" cfg.ensureClasses));
    missingClasses = lib.filter (c: !(cfg.ensureClasses ? ${c})) expectedClasses;
  in {
    assertion = missingClasses = [ ];
    message = ''
      One or more values of `config.hardware.printers.ensureClasses.<name>.classes`
      contained values not present in `config.hardware.printers.ensureClasses`

      Missing classes:
      ${lib.concatMapStringsSep "\n" (p: "  - ${p}") missingClasses}
    '';
  })
  (let
    expectedPrinters = lib.uniqueStrings (lib.concatLists (lib.catAttrs "printers" cfg.ensureClasses));
    missingPrinters = lib.subtractLists cfg.ensurePrinters expectedPrinters;
  in {
    assertion = missingPrinters == [ ];
    message = ''
      One or more values of `config.hardware.printers.ensureClasses.<name>.printers`
      contained values not present in `config.hardware.printers.ensurePrinters`

      Missing printers:
      ${lib.concatMapStringsSep "\n" (p: "  - ${p}") missingPrinters}
    '';
  })
];
```
(I haven't tested this code apart from some basic nix-repling, there might be a typo or two, and the formatter probably won't be very happy)
