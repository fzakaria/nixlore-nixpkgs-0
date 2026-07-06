From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Mon, 06 Jul 2026 07:59:27 +0000
Message-ID: <524127.rc3527259961@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3488156721@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3488156721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3527259961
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

You're right, sorry, I misread the "*" in the [search](https://search.nixos.org/options?channel=unstable&query=ensurePrinters#show=option%253Ahardware.printers.ensurePrinters) to mean that it was an attrset :facepalm:. It would instead have to be something like `assert (subtractLists (map (printer: printer.name) config.hardware.printers.ensurePrinters) config.services.printing.ensureClasses.printers) == []`.
