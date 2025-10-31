From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: set maintainer labels from latest maintainer map
Date: Fri, 31 Oct 2025 22:55:03 +0000
Message-ID: <457243.rc2482865015@nixpkgs.nixlore.dev>
In-Reply-To: <457243.patch.6b5e6cbbee63@nixpkgs.nixlore.dev>
References: <457243@nixpkgs.nixlore.dev> <457243.patch.6b5e6cbbee63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457243#discussion_r2482865015
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -105,9 +105,9 @@ let
> [...]
> -
> -  packagesPerMaintainer = lib.mapAttrs (
> -    maintainer: packages: map (pkg: pkg.packageName) packages
> -  ) byMaintainer;
>  in
> -packagesPerMaintainer
> +{
> +  maintainers = lib.mapAttrs (_: pkgs: map (pkg: pkg.packageName) pkgs) byMaintainer;

Could be simplified:


```suggestion
  maintainers = lib.mapAttrs (_: map (pkg: pkg.packageName)) byMaintainer;
```

Or if we don't need to be strict about `pkg ? packageName` on all items, we can use `builtins.catAttrs`:


```suggestion
  maintainers = lib.mapAttrs (_: lib.catAttrs "packageName") byMaintainer;
```
