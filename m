From: "RensOliemans" <RensOliemans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain persistentTimer option in borgbackups
Date: Mon, 07 Sep 2026 18:15:12 +0000
Message-ID: <482993.rc3951918476@nixpkgs.nixlore.dev>
In-Reply-To: <482993.rc3948461196@nixpkgs.nixlore.dev>
References: <482993@nixpkgs.nixlore.dev> <482993.rc3948461196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482993#discussion_r3951918476
X-GitHub-Login: RensOliemans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.md b/nixos/modules/services/backup/borgbackup.md
> @@ -150,9 +150,15 @@ To backup your home directory to borgbase you have to:
> [...]
>            };
> -        }}
> +        }
> +
> +    The
> +    [persistentTimer](https://search.nixos.org/options?show=services.borgbackup.jobs.%3Cname%3E.persistentTimer)
> +    option is recommended for remote backups since this instructs the
> +    backup timer to wait before the network is online.

Right, but the `network-online.target` dep is only listed in `After=` and `Wanted=` if `cfg.persistentTimer`, no?

See [borgbackup.nix#L199](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/backup/borgbackup.nix#L199) - or am I misunderstanding it?
