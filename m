From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: explain persistentTimer option in borgbackups
Date: Mon, 07 Sep 2026 09:41:19 +0000
Message-ID: <482993.rc3948461196@nixpkgs.nixlore.dev>
In-Reply-To: <482993.patch.473b779e5431@nixpkgs.nixlore.dev>
References: <482993@nixpkgs.nixlore.dev> <482993.patch.473b779e5431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482993#discussion_r3948461196
X-GitHub-Login: h7x4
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

I could be wrong, but this explanation and reasoning contradicts my previous understanding of the persistent timer.

The persistent timer will save the last timestamp to disk, so that if the machine has been off for a while, the machine will recognize that it has missed its deadline on bootup, and will immediately try to start the unit (after unit deps listed in directives like `After=` and `Requires=`). I don't think waiting until the network is online is relevant here, that should be guaranteed by putting things like `network-online.target` in the ordering directives.
