From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: remove dash from closure if autologinOnce is disabled
Date: Wed, 12 Aug 2026 08:17:05 +0000
Message-ID: <550137.rc3764709126@nixpkgs.nixlore.dev>
In-Reply-To: <550137.patch.c9678586835d@nixpkgs.nixlore.dev>
References: <550137@nixpkgs.nixlore.dev> <550137.patch.c9678586835d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550137#discussion_r3764709126
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -179,7 +176,15 @@ in
> [...]
>          ""
> -        (pkgs.writers.writeDash "getty" autologinScript)
> +        (
> +          let
> +            args = "--noclear --keep-baud $TTY 115200,38400,9600 $TERM";
> +          in
> +          if cfg.autologinOnce then
> +            (pkgs.writers.writeBash "getty" (autologinOnceScript args))

In general I prefer `writeShellApplication` because it runs shellcheck, which ensures that all of our bash code is somewhat sane. Not blocking though if you don't agree on this.
