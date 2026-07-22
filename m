From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 22 Jul 2026 20:14:55 +0000
Message-ID: <524127.rc3633491531@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3488169843@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3488169843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3633491531
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -130,29 +240,83 @@ in
> [...]
> +            populatedClasses = lib.pipe cfg.ensureClasses [
> +              (lib.mapAttrsToList populateClass)
> +              concatNL
> +            ];
> +            enables = lib.pipe cfg.ensureClasses [
> +              (attrMap enableClass)
> +              concatNL
> +            ];

@l0b0 
Unless you disagree, I'm going to go forward with creating the empty classes with no warnings.

Why:

1. CUPS Web interface allows for the creation of empty classes. There is no invariant against empty classes inherant in the CUPS system so why invent one for the NixOS interface?
2. Empty classes allow for people to more gradually make their setup more declarative. Allowing empty classes lets people add printers to them imperatively, with GUI tools, for example. Managing printers is something that some people may think should stay imperative, like the user password or disk partitioning.
