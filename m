From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mautrix-meta: add new instagram mode, fix tests
Date: Fri, 07 Aug 2026 01:25:32 +0000
Message-ID: <549465.rc3732820383@nixpkgs.nixlore.dev>
In-Reply-To: <549465.rc3731433144@nixpkgs.nixlore.dev>
References: <549465@nixpkgs.nixlore.dev> <549465.rc3731433144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549465#discussion_r3732820383
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/mautrix-meta-postgres.nix b/nixos/tests/matrix/mautrix-meta-postgres.nix
> @@ -90,12 +90,20 @@ in
> [...]
> -              database = {
> -                type = "postgres";
> -                uri = "postgres:///mautrix-meta-instagram?host=/var/run/postgresql";
> -              };
> -
>                bot.username = botUserName;
> +
> +              bot.avatar = "remove";

In the offline NixOS VM test environment, Synapse attempts to resolve the default avatar's MXC URI (mxc://maunium.net/...), causing a 60-second federation timeout, which slows down the tests. I've updated both test files to group the bot options together and cleanly set bot.avatar = "" to prevent this timeout.
