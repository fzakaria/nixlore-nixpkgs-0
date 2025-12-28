From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Sun, 28 Dec 2025 15:07:17 +0000
Message-ID: <472797.rc2649754967@nixpkgs.nixlore.dev>
In-Reply-To: <472797.rc2648788322@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev> <472797.rc2648788322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797#discussion_r2649754967
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
> @@ -4,25 +4,21 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-oe8RG8E7xcp3ZqdDXYvpOVF3AfeSBFMherHD1YYFE/M=";
> +    rev = "64f37500a195d9c4e01eb3a97199b00515e9fd7a";
> +    hash = "sha256-j6+bzWfYTBMjgJbyd6JQno2eFTUGHYAv8c4x1Ocp878=";
>    };
>  
> -  vendorHash = "sha256-kLQH7mMmBSsS9av+KnnEuBwiH6hzBOSozrn+1X+8774=";
> +  vendorHash = "sha256-Jq6SMnCUvuccEP85x1EEYnafUEeBT+AmqeikFvesMYY=";

Thank you, this is really helpful! Especially the eval code. The goal with srcbot is to special case the dependency drvs derived from updated sources (like .src or .goModules). 

> By the way, is your srcbot publicly available? 

It's currently not. I'm cleaning up the code and will push shortly

> doesn't rebuild sources 

I don't think `--rebuild` will re-fetch the src attribute. Does nixpkgs-review (or nix) have a way to do this? The only way I found to do this was to get the src path, prune it  (+other intermediate attributes), then build again.

> it's not trivial to verify treewides that touch many src

The bot right now does inference only based on commit name. It parses `mop` out of `mop: $description`. I'd like to add a more clever inference heuristic!
