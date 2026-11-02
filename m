From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/incus: disable sandbox during channel init in containers
Date: Mon, 02 Nov 2026 21:26:59 +0000
Message-ID: <582361.rc4447941515@nixpkgs.nixlore.dev>
In-Reply-To: <582361.rc4447152013@nixpkgs.nixlore.dev>
References: <582361@nixpkgs.nixlore.dev> <582361.rc4447152013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582361#discussion_r4447941515
X-GitHub-Login: ElvishJerricco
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

> Should I update this to always set sandbox as @qweered suggested above, or just ship this as-is?

It doesn't really matter IMO. I'd lean toward leaving it as is, since I tend to prefer to avoid setting the same value as the default when the intent really is to let it be the default rather than to benefit from the value that happens to be the default value.
