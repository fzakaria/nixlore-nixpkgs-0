From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Sun, 16 Aug 2026 02:17:32 +0000
Message-ID: <524127.rc3790746774@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3671937913@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3671937913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3790746774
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

Nope, I was meaning to write `lib.textClosureList`, probably thinking about `pkgs.writeText` at the same time :)
