From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Sun, 05 Jul 2026 21:44:15 +0000
Message-ID: <524127.rc3525679946@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3488169843@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3488169843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3525679946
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

Maybe we could create the empty classes and then throw an evaluation warning?
