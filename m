From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arro3: Init at 0.5.1
Date: Fri, 29 Aug 2025 20:18:58 +0000
Message-ID: <433369.rc2311114238@nixpkgs.nixlore.dev>
In-Reply-To: <433369.patch.4113c68e441c@nixpkgs.nixlore.dev>
References: <433369@nixpkgs.nixlore.dev> <433369.patch.4113c68e441c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433369#discussion_r2311114238
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -905,6 +905,12 @@ self: super: with self; {
> [...]
>    arris-tg2492lg = callPackage ../development/python-modules/arris-tg2492lg { };
>  
> +  arro3-compute = (callPackage ../development/python-modules/arro3 { }).arro3-compute;
> +
> +  arro3-core = (callPackage ../development/python-modules/arro3 { }).arro3-core;
> +
> +  arro3-io = (callPackage ../development/python-modules/arro3 { }).arro3-io;
> +

1. When calling a set of packages (rather than a package) you should use `callPackages` not `callPackage`
   This will add `.override` to each package in the set, rather than to the set itself.
2. Here, it'd be simpler to inherit each package from a single call:

```suggestion
  inherit (callPackages ../development/python-modules/arro3 { })
    arro3-compute
    arro3-core
    arro3-io
    ;

```
