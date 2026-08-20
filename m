From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 20 Aug 2026 18:22:02 +0000
Message-ID: <524127.rc3824243074@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3671937913@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3671937913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3824243074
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

@h7x4 Ok. I fixed some issues with the assertions and rewrote a couple of lines to clean them up a little bit. Did some testing and everything seems to work now so I pushed it.

The error messages right now only show the names of the undefined printers/classes, not which class referenced them. By including a list of referencing classes for each class/printer, we could potentially give the user more context in their error messages, perhaps like this:

```
- ptinter-1 (included in class(es): c1, c2)
```

If you think that's a good idea, I can add it to the code, at the cost of either elegance or conciseness. 

Edit: I'm going to develop it as a seperate commit and either scrap it or merge it into this commit
