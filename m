From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: clarify that root commands need a login shell
Date: Thu, 02 Jul 2026 14:36:17 +0000
Message-ID: <534690.rc3513888340@nixpkgs.nixlore.dev>
In-Reply-To: <534690.patch.e209c156788e@nixpkgs.nixlore.dev>
References: <534690@nixpkgs.nixlore.dev> <534690.patch.e209c156788e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534690#discussion_r3513888340
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
> @@ -84,9 +85,18 @@ by running
> [...]
> +Channels are set per user: `nix-channel` reads and writes its channel
> +list from `$HOME/.nix-channels`, so it always acts on the channels of
> +whoever owns the current `$HOME`. This has two consequences:
> +
> +- Running `nix-channel --add` as a non-root user (or without `sudo`)
> +  will not affect the system channel used by
> +  `/etc/nixos/configuration.nix`.
> +- Becoming root with a *non-login* shell (plain `sudo`/`su`) keeps your

Same here.

If you want to keep the bad path. Switch the order.

Happy path first, mention a common mistake later
