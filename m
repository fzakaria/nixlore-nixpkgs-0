From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 01 Jul 2026 21:50:12 +0000
Message-ID: <524127.rc3509227247@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3488156721@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3488156721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3509227247
X-GitHub-Login: BenRaz123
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

The list of printers is supposed to be a list of symbolic printer names, as declared in `hardware.ensurePrinters`[^1]. Would a good example be something like `["mfcJ1260W" "epson-scanner"]`?

Additionally, maybe each printer in `hardware.printers.ensurePrinter` could have a `classes` attribute instead of each class having a `printers` attribute. What do you think?

[^1]: Technically, the code does not forbid adding printers that have not been configured declaratively, but the configuration will fail to apply if those printers dont exist at the time the system is reloaded.
I think it might be a good idea to make the fact that the printers are declaratively configured a hard requirement, as that removes the dependency on the preexisting system state and lets us reason better about the configuration.
