From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Sun, 05 Jul 2026 20:56:39 +0000
Message-ID: <524127.rc3525621081@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3488156721@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3488156721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3525621081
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

I agree that validating the printers would be a good idea but slight problem: `hardware.printers.ensurePrinter` is a list not a table so you can't access printers like that. There is actually no way of accessing printers by name except by using their string name. (Something like `filter (p: p.name==x) hardware.printers.ensurePrinters)` instead of something like `hardware.printers.ensurePrinters.${x}`
