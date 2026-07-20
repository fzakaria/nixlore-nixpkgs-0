From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymol: fix AttributeError in `set` command
Date: Mon, 20 Jul 2026 14:06:12 +0000
Message-ID: <543802.rc3614878139@nixpkgs.nixlore.dev>
In-Reply-To: <543802.patch.38e360011adc@nixpkgs.nixlore.dev>
References: <543802@nixpkgs.nixlore.dev> <543802.patch.38e360011adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543802#discussion_r3614878139
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pymol/package.nix b/pkgs/by-name/py/pymol/package.nix
> @@ -75,6 +75,11 @@ python3Packages.buildPythonApplication rec {
>        url = "https://github.com/schrodinger/pymol-open-source/commit/17c6cbd96d52e9692fd298daec6c9bda273a8aad.patch";
>        hash = "sha256-dcYRzUhiaGlR3CjQ0BktA5L+8lFyVdw0+hIz3Li7gDQ=";
>      })
> +    # Fixes `set` command with int/float arguments, i.e. `set transparency, 0.5`
> +    (fetchpatch {

Please use `fetchpatch2` here.
https://github.com/NixOS/nixpkgs/blob/09f6928f83a7eba5bd3fa17cd80e60b261520df4/pkgs/README.md?plain=1#L619-L621
