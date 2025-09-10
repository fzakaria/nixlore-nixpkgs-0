From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Make gccgo look like go
Date: Wed, 10 Sep 2025 15:27:32 +0000
Message-ID: <430137.rc2337141551@nixpkgs.nixlore.dev>
In-Reply-To: <430137.rc2334565311@nixpkgs.nixlore.dev>
References: <430137@nixpkgs.nixlore.dev> <430137.rc2334565311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430137#discussion_r2337141551
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9772,6 +9772,10 @@ with pkgs;
>      go = buildPackages.go_1_25;
>    };
>  
> +  buildGccGoModule = callPackage ../build-support/go/module.nix {
> +    go = buildPackages.gccgo;
> +  };
> +

I think I would prefer we don't do this for now, and if it turns out this is something that's needed beyond testing / hacks to try building stuff until we change the default for unsupported platforms, we can reconsider.
