From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Sat, 26 Sep 2026 12:02:16 +0000
Message-ID: <566932.rc4111308490@nixpkgs.nixlore.dev>
In-Reply-To: <566932.rc4108324420@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.rc4108324420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4111308490
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -16,17 +17,31 @@
>    nixosTests,
>  }:
>  
> +let
> +  matcherPython = python3.withPackages (ps: [

@booxter The best I could do here was using stock `python3.pkgs.beets` instead of overriding/pinning beets 2.14.0. For that I needed to relax beets only the upstream `lap` version pin via `pythonRelaxDeps`. I guess it is ok to do it, I am maintainer of beets as well. But in any case I will add a couple of its maintainers to this PR as well.
