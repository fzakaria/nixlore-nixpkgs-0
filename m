From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/testing: don't require kvm if only containers are specified
Date: Sun, 05 Jul 2026 17:33:58 +0000
Message-ID: <538271.rc3525326998@nixpkgs.nixlore.dev>
In-Reply-To: <538271.patch.bb3215658765@nixpkgs.nixlore.dev>
References: <538271@nixpkgs.nixlore.dev> <538271.patch.bb3215658765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538271#discussion_r3525326998
X-GitHub-Login: tfc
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

hmm why not ask for length of nodes being > 0 here?
