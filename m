From: "aaronwuerth" <aaronwuerth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: escape arguments passed to `nixos-upgrade`
Date: Mon, 26 Oct 2026 07:30:00 +0000
Message-ID: <578965.rc4374860687@nixpkgs.nixlore.dev>
In-Reply-To: <578965.rc4372763166@nixpkgs.nixlore.dev>
References: <578965@nixpkgs.nixlore.dev> <578965.rc4372763166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578965#discussion_r4374860687
X-GitHub-Login: aaronwuerth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -274,10 +275,12 @@ in
>            readlink = "${pkgs.coreutils}/bin/readlink";
>            shutdown = "${config.systemd.package}/bin/shutdown";
>            upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) "--upgrade";
> +          handleShellArgs =
> +            if lib.versionAtLeast config.system.stateVersion "26.11" then lib.escapeShellArgs else toString;

Yeah, I forgot, that people on unstable could already have stateVersion 26.11 in their config.

Maybe it would be better to introduce a toggle and have it default to the old behavior and warn people if they have not changed it. Then maybe the new behavior can be made default in a future release.

I don't think it would be a good idea to just break it, since it might cause people to miss security updates. But maybe this isn't an issue for people on unstable, since other breaking changes can cause updates to fail too.
