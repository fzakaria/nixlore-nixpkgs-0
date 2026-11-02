From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/incus: disable sandbox during channel init in containers
Date: Mon, 02 Nov 2026 20:16:57 +0000
Message-ID: <582361.rc4447256113@nixpkgs.nixlore.dev>
In-Reply-To: <582361.rc4447152013@nixpkgs.nixlore.dev>
References: <582361@nixpkgs.nixlore.dev> <582361.rc4447152013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582361#discussion_r4447256113
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
> @@ -89,7 +93,7 @@ in
>            echo "unpacking the NixOS/Nixpkgs sources..."
>            mkdir -p /nix/var/nix/profiles/per-user/root
>            ${lib.getExe' config.nix.package.out "nix-env"} -p /nix/var/nix/profiles/per-user/root/channels \
> -            -i ${channelSources} --quiet --option build-use-substitutes false
> +            -i ${channelSources} --quiet --option build-use-substitutes false${lib.optionalString config.system.installer.channel.disableSandbox " --option sandbox false"}

I actually wrote it this way to avoid causing a change in the existing installers. I agree this is a nit, and unless someone insists on changing it I'd leave as-is.

FWIW this module also previously conditioned the sandbox before the removal of scripted. It had `${lib.optionalString config.boot.initrd.systemd.enable "--option sandbox false"}`
