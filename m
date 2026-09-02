From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Wed, 02 Sep 2026 16:41:43 +0000
Message-ID: <550580.rc3916433174@nixpkgs.nixlore.dev>
In-Reply-To: <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3916433174
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -131,6 +163,57 @@ in
> [...]
> +                type = lib.types.str;
> +                description = ''
> +                  The function body. You may provide a path or a string containing the fish function body.
> +                '';
> +              };
> +
> +              modifiers = lib.mkOption {
> +                type = lib.types.str;

It's best for options to be structured Nix code when possible, as opposed to strings. For the flags, we can easily use `lib.cli.toCommandLineShellGNU` on the implementation, and have this option be an `attrsOf (nullOr (oneOf (listOf (nullOr (oneOf bool str number)) bool str number)`

Alternatively, `lib.types.anything` also works. Either way, we will need a `defaultText` saying something along the lines of `input for 'lib.cli.toCommandLine'`.
