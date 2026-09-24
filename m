From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autoUpgrade: re-introduce reboot triggers
Date: Thu, 24 Sep 2026 17:57:24 +0000
Message-ID: <476361.rc4096778793@nixpkgs.nixlore.dev>
In-Reply-To: <476361.rc4096767539@nixpkgs.nixlore.dev>
References: <476361@nixpkgs.nixlore.dev> <476361.rc4096767539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476361#discussion_r4096778793
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -197,133 +214,242 @@ in
> [...]
> 
> -    systemd.timers.nixos-upgrade = {
> -      timerConfig = {
> -        RandomizedDelaySec = cfg.randomizedDelaySec;
> -        FixedRandomDelay = cfg.fixedRandomDelay;
> -        Persistent = cfg.persistent;
> +              diff="$(
> +                jq \

Also, it seems that the current approach won't show _new_ reboot triggers, right?

We'll restart the machine fine, but the new triggers will be missing from the `Reboot triggers changed:` diff.
