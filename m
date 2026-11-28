From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Sat, 28 Nov 2026 18:13:24 +0000
Message-ID: <582670.rc4728256008@nixpkgs.nixlore.dev>
In-Reply-To: <582670.rc4584621951@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.rc4584621951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4728256008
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

Yes this is fine for now. I don't actually think that /bin/sh and so on for envfs need to be created as early as activation scripts run. As far as I understand it, envfs is designed so that people can interactively execute their scripts so creating them before sysinit or even later is most likely fine.
