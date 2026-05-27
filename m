From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: only require kvm system features when forceAccel is set
Date: Wed, 27 May 2026 07:54:57 +0000
Message-ID: <524345.rc3309322958@nixpkgs.nixlore.dev>
In-Reply-To: <524345.rc3303466753@nixpkgs.nixlore.dev>
References: <524345@nixpkgs.nixlore.dev> <524345.rc3303466753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524345#discussion_r3309322958
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -58,14 +58,14 @@ let
>        };
>        kvm = mkOption {
>          type = types.bool;
> -        default = isLinux;
> -        defaultText = lib.literalMD "`true` if built to run on Linux.";
> +        default = config.qemu.forceAccel && isLinux;

> forceAccel = mkOptionDefault requiredFeatures.kvm

As I understand this would break all tests that currently rely on tcg, e.g. run on non kvm enabled linuxes since now forceAccel will default to true.
