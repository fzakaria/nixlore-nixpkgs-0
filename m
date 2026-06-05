From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add readme
Date: Fri, 05 Jun 2026 09:39:47 +0000
Message-ID: <527771.rc3361782309@nixpkgs.nixlore.dev>
In-Reply-To: <527771.patch.640c05e8f315@nixpkgs.nixlore.dev>
References: <527771@nixpkgs.nixlore.dev> <527771.patch.640c05e8f315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771#discussion_r3361782309
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -710,106 +710,136 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          systemd-boot-extraEntries
> +          systemd-boot-extraFiles
> +          systemd-boot-fallback
> +          systemd-boot-garbage-collect-entry
> +          systemd-boot-memtest86
> +          systemd-boot-memtestSortKey
> +          systemd-boot-netbootxyz
> +          systemd-boot-no-bootspec

I was thinking recently that we should just remove the enable option for bootspec. I think it's purely a leftover from the time we introduced bootspec.
The option is already marked internal and I don't think anything sets it in-tree. I also don't think that there is any benefit in disabling it.

I think we should remove this test, and plan to remove the option entirely in a separate PR.
