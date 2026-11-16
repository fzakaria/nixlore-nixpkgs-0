From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Mon, 16 Nov 2026 18:09:32 +0000
Message-ID: <582670.rc4589581405@nixpkgs.nixlore.dev>
In-Reply-To: <582670.rc4584621951@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.rc4584621951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4589581405
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -267,14 +278,28 @@ in
> [...]
> +          # sh. Exchange it atomically so that /bin/sh never disappears.
> +          mv --exchange --no-target-directory /.bin.tmp /bin
> +          rm -f /.bin.tmp/sh
> +          rmdir /.bin.tmp
> +        else
> +          mv --no-target-directory /.bin.tmp /bin # atomically replace /bin
> +        fi
> +      ''

Yeah, OTOH I would still like to do https://github.com/NixOS/nixpkgs/pull/527922 and that also requires this to be configurable with an option, since nixos-init phases cannot just be overridden.

If you have thoughts on that PR, I'd love to hear them too ;)
