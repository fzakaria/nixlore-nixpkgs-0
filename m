From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: only require kvm system features when forceAccel is set
Date: Tue, 26 May 2026 17:49:55 +0000
Message-ID: <524345.rc3305777340@nixpkgs.nixlore.dev>
In-Reply-To: <524345.rc3303466753@nixpkgs.nixlore.dev>
References: <524345@nixpkgs.nixlore.dev> <524345.rc3303466753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524345#discussion_r3305777340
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

> This makes sense but may lead tests to be scheduled on non-kvm hardware and be really slow (in both nix community build infra and companies).

This could happen if anyone has machines that are tagged with `nixos-test` but not with kvm/apple-virt. Not sure why anyone would do that since in the past both were required to run any nixos tests.
