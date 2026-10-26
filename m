From: "aaronwuerth" <aaronwuerth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: escape arguments passed to `nixos-upgrade`
Date: Mon, 26 Oct 2026 11:28:20 +0000
Message-ID: <578965.rc4376708189@nixpkgs.nixlore.dev>
In-Reply-To: <578965.rc4372763166@nixpkgs.nixlore.dev>
References: <578965@nixpkgs.nixlore.dev> <578965.rc4372763166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578965#discussion_r4376708189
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

I have introduced the `stateRevision` option, by setting it to 1, configurations with stateVersions below 26.11 can opt in to the new behavior and the code can be shared between hosts with different stateVersions.
