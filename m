From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Wed, 27 Aug 2025 00:20:08 +0000
Message-ID: <434501.rc2302463307@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280937949@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280937949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2302463307
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3514,9 +3514,9 @@ with pkgs;
>  
>    importNpmLock = callPackages ../build-support/node/import-npm-lock { };
>  
> -  nodePackages_latest = dontRecurseIntoAttrs nodejs_latest.pkgs;
> +  nodePackages_latest = recurseIntoAttrs nodejs_latest.pkgs;
>  
> -  nodePackages = dontRecurseIntoAttrs nodejs.pkgs;

> > I suppose we could disable the builds for R since those packages tend to compile very quickly
> 
> So maybe, build-wise, adding R packages wouldn't be that much of a problem.

For hydra.nixos.org, it seems build time of each packages affects much less the throughput than the number of packages to build.  In other words, many small packages are much harder than a few large packages for hydra.nixos.org.

This is our experience for `emacsPackages`.  `emacsPackages` are 6k (for one platform) small packages.  Building them takes 30 minutes on my desktop.  However, due to its large number, we were kindly [asked][1] by the infra team [to][2] target staging.  (I totally support infra team's request and I am sorry we added some extra work for them.  I mention these only to help the discussion here: estimating the potential influence of this PR.)

[1]: https://github.com/NixOS/nixpkgs/pull/188110#issuecomment-1227421839
[2]: https://github.com/NixOS/nixpkgs/pull/272785
