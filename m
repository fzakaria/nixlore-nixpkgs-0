From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 02 Jul 2026 07:42:09 +0000
Message-ID: <524127.rc3511299793@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3488169843@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3488169843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3511299793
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

Good point. We could either assert that the classes must not be empty (but maybe someone wants empty classes to manually add printers to them), or do the class definitions first and then the printer-specific configuration per printer.
