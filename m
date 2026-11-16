From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Mon, 16 Nov 2026 10:33:46 +0000
Message-ID: <582670.rc4584621951@nixpkgs.nixlore.dev>
In-Reply-To: <582670.patch.dae7f99c2dfd@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.patch.dae7f99c2dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4584621951
X-GitHub-Login: nikstur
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

nit, feel free to ignore: I don't really love that we separate the symlink bin -> /usr/bin  from the creation of /bin/sh only for envfs. Might make more sense to just duplicate this in the envfs module (since it is a peculiarity of the envfs module).
