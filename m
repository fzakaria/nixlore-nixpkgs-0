From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Sat, 28 Nov 2026 18:27:32 +0000
Message-ID: <582670.rc4728300547@nixpkgs.nixlore.dev>
In-Reply-To: <582670.rc4584621951@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.rc4584621951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4728300547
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

But that's basically what we're doing now, right? We're just offering an option to opt out of creating those symlinks so that things like envfs can start from a clean slate and a later activation also doesn't try to write those symlinks into the envfs mount.
The actual envfs stuff is happening later and not in an activation script IIRC.
