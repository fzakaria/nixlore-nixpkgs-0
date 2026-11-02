From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/incus: disable sandbox during channel init in containers
Date: Mon, 02 Nov 2026 21:00:22 +0000
Message-ID: <582361.rc4447685160@nixpkgs.nixlore.dev>
In-Reply-To: <582361.rc4447152013@nixpkgs.nixlore.dev>
References: <582361@nixpkgs.nixlore.dev> <582361.rc4447152013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582361#discussion_r4447685160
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

We do need to be able to disable the sandbox for incus, at least for lxc-ci. They do some validations of the images without [security.nesting](https://linuxcontainers.org/incus/docs/main/reference/instance_options/#instance-security:security.nesting) enabled, meaning nix's sandbox doesn't work. 

Should I update this to always set sandbox as @qweered suggested above, or just ship this as-is?
