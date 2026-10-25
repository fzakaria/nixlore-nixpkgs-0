From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: escape arguments passed to `nixos-upgrade`
Date: Sun, 25 Oct 2026 22:31:43 +0000
Message-ID: <578965.rc4372763166@nixpkgs.nixlore.dev>
In-Reply-To: <578965.patch.c3bf1932b833@nixpkgs.nixlore.dev>
References: <578965@nixpkgs.nixlore.dev> <578965.patch.c3bf1932b833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578965#discussion_r4372763166
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025223143.lHnBbtObWOLHfuEeyLVWkK2Du6m-uWY4HpiaS3IM0yQ@z>

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -274,10 +275,12 @@ in
>            readlink = "${pkgs.coreutils}/bin/readlink";
>            shutdown = "${config.systemd.package}/bin/shutdown";
>            upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) "--upgrade";
> +          handleShellArgs =
> +            if lib.versionAtLeast config.system.stateVersion "26.11" then lib.escapeShellArgs else toString;

Won't this break the use case, where a single repo contains multiple hosts all managed with a shared config, and some hosts are prior to 26.11 and some are at 26.11 ?

I generally avoid breaking changes but in this case being a side effect of solving a real bug, i would tend to think it would be acceptable. Existing users will probably be glad to be able to get rid of those escapes.

There's also a dedicated thread for announcing breaking changes on discourse.
