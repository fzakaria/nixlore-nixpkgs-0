From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Sun, 28 Jun 2026 16:07:37 +0000
Message-ID: <524127.rc3488156721@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3488156721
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

I have no idea what the strings should be here. Are they key names of printers configured elsewhere? Full printer configurations somehow concatenated into single strings? Printer URLs? Something else?

It would be good to include an example of how to refer to printers already configured elsewhere. Ideally in a dynamic way, such as

```
mapAttrs (name: definition: some function) config.hardware.printers.ensurePrinters
```
