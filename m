From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto: introduce source.json files per version
Date: Mon, 12 Oct 2026 07:40:09 +0000
Message-ID: <560786.rc4245667635@nixpkgs.nixlore.dev>
In-Reply-To: <560786.patch.a4525c1a3d64@nixpkgs.nixlore.dev>
References: <560786@nixpkgs.nixlore.dev> <560786.patch.a4525c1a3d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560786#discussion_r4245667635
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -23,24 +26,68 @@
> [...]
> +        (oldAttrs.patches or [ ])
> +        ++ [
> +          # See patches in openjdk/generic.nix.
> +          ./25/remove_removal_of_wformat_during_test_compilation.patch
> +        ]
> +      else
> +        (oldAttrs.patches or [ ]);
> +

This feels like extra duplication that shouldn't be there, but considering it needs to remove an already applied patch it makes sense.

It just feels slightly wrong to me.
