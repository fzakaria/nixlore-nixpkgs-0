From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Sun, 26 Jul 2026 10:15:52 +0000
Message-ID: <544193.rc3652260278@nixpkgs.nixlore.dev>
In-Reply-To: <544193.patch.325e6b233175@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev> <544193.patch.325e6b233175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#discussion_r3652260278
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vz-vm.nix b/nixos/modules/virtualisation/vz-vm.nix
> @@ -0,0 +1,452 @@
> [...]
> +                echo "Building Nix store image, this can take a minute on first boot..." >&2
> +
> +                # Build into a temp file so an interrupted run leaves no truncated image behind.
> +                storeImageTmp="$storeImage.tmp.$$"
> +                # shellcheck disable=SC2064
> +                trap "rm -f '$storeImageTmp'" EXIT
> +
> +                ${hostPkgs.gnutar}/bin/tar --create \

This code is copied verbatim from `qemu-vm.nix` `startVM` script. I'm wondering if we can factor it out so it's not duplicated.  Not a huge blocker but it's annoying that we have this twice.
