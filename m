From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/testing: don't require kvm if only containers are specified
Date: Sun, 05 Jul 2026 18:35:30 +0000
Message-ID: <538271.rc3525406857@nixpkgs.nixlore.dev>
In-Reply-To: <538271.rc3525326998@nixpkgs.nixlore.dev>
References: <538271@nixpkgs.nixlore.dev> <538271.rc3525326998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538271#discussion_r3525406857
X-GitHub-Login: winterqt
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

Oops yeah that’s very right. Sorry!

Regarding the spelling: I copied from surrounding lines doing the length check — should we fix those while we’re at it, for consistency?
