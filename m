From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/incus: disable sandbox during channel init in containers
Date: Mon, 02 Nov 2026 20:53:18 +0000
Message-ID: <582361.rc4447602989@nixpkgs.nixlore.dev>
In-Reply-To: <582361.rc4447152013@nixpkgs.nixlore.dev>
References: <582361@nixpkgs.nixlore.dev> <582361.rc4447152013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582361#discussion_r4447602989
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

I don't think we ever figured out *why* systemd stage 1 required this command to disable the sandbox. Whatever it was, it no longer seemed to be an issue when I checked it again for the removal of scripted stage 1. If there are still some contexts where it's necessary for one reason or another, I think having an option for it like this is a good idea.

But yea, avoiding the installer rebuild is a nice but unimportant benefit to the way this is currently written.
