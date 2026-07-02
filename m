From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 02 Jul 2026 07:31:15 +0000
Message-ID: <524127.rc3511240265@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3488156721@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3488156721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3511240265
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +109,60 @@ in
> [...]
> +                A list of printers included in this class.
> +
> +                ::: {.warning}
> +                Print jobs to this class will quietly fail if there are no
> +                printers in this class. CUPS reports them as pending
> +                :::
> +              '';
> +            };

Requiring that the printers are declaratively configured would probably be a good starting point. It would allow the example to be something like `literalExpression "[config.hardware.printers.ensurePrinter.foo.name, config.hardware.printers.ensurePrinter.bar.name]"`, which would fail at build time if either of those printers don't exist, rather than silently at runtime.

(Another option be for the list to refer directly to the printers, not their names, as in `[config.hardware.printers.ensurePrinter.foo, config.hardware.printers.ensurePrinter.bar]`. That way, if this code ever needs to get some information from those printers, we can do `printer.property` rather than having to look it up first with `config.hardware.printers.ensurePrinter.${printer}.property`. (There's even the problem that the printer name property is not linked to the `ensurePrinter` attribute name, so this lookup will only work if the name is the same as the attribute name.) But since we don't need to do any such lookup in the current code, we can leave it as a set of strings. YAGNI.)

If people want it, we could later add a free-form list of strings to refer to manually configured printers, or printers where the attribute name and the printer name are not the same.
