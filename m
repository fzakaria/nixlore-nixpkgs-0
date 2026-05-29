From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: only require kvm system features when forceAccel is set
Date: Fri, 29 May 2026 03:43:36 +0000
Message-ID: <524345.rc3321996531@nixpkgs.nixlore.dev>
In-Reply-To: <524345.rc3303466753@nixpkgs.nixlore.dev>
References: <524345@nixpkgs.nixlore.dev> <524345.rc3303466753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524345#discussion_r3321996531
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

ok if we acknowledge that running tests with accel enabled is what we want the user to do, then we should default forceAccel to true like @jgt suggested above. Or even replace that option with an opt-out `disableAccel`. This option is still fresh so it can still be changed.
