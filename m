From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/testing: don't require kvm if only containers are specified
Date: Sun, 05 Jul 2026 17:41:15 +0000
Message-ID: <538271.rc3525336589@nixpkgs.nixlore.dev>
In-Reply-To: <538271.rc3525326998@nixpkgs.nixlore.dev>
References: <538271@nixpkgs.nixlore.dev> <538271.rc3525326998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538271#discussion_r3525336589
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -58,8 +58,8 @@ let
>        };
>        kvm = mkOption {
>          type = types.bool;
> -        default = isLinux;
> -        defaultText = lib.literalMD "`true` if built to run on Linux.";
> +        default = isLinux && builtins.length (lib.attrNames containers) == 0;

Good catch and actually the current approach is wrong since you totally can have both VMs and containers in a test.

Given this line needs to be touched anyways, I'd propose `nodes != {}` as the less clunky variant to read.
