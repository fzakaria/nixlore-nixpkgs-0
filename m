From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Sun, 28 Jun 2026 16:18:02 +0000
Message-ID: <524127.rc3488169843@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3488169843
X-GitHub-Login: l0b0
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

These all operate on the same `cfg.ensureClasses` input. Unless there's a good reason to create all of the class definitions before adding all of the printers to the classes, etc, I would instead generate the script block _for each printer_ and run that. Removing the collation should simplify both the script and the Nix code to generate it.
