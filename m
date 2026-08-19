From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 19 Aug 2026 03:07:15 +0000
Message-ID: <524127.rc3809750513@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3671937913@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3671937913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3809750513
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

Ah. That's way cleaner than the code I had hacked together with genericClosure. I also really like `config.assertions`. I had no idea that was a thing!

I'm going to test out the code a little and then merge it.
