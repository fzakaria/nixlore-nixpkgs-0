From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arro3: Init at 0.5.1
Date: Mon, 01 Sep 2025 09:02:21 +0000
Message-ID: <433369.rc2313345315@nixpkgs.nixlore.dev>
In-Reply-To: <433369.rc2311114238@nixpkgs.nixlore.dev>
References: <433369@nixpkgs.nixlore.dev> <433369.rc2311114238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433369#discussion_r2313345315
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

Usually we have access to both `callPackage` and `callPackages`, however here we are in a python "scope" created by [`passthrufun.nix`](https://github.com/NixOS/nixpkgs/blob/3fd7822601de3de0d4d3776f1ad5a20fda6fe2ea/pkgs/development/interpreters/python/passthrufun.nix#L29) using `makeScopeWithSplicing'`.

It seems `makeScopeWithSplicing'` only provides a `callPackage`: https://github.com/NixOS/nixpkgs/blob/4113c68e441cea4bf1db6e48fe30424c4b9a1817/lib/customisation.nix#L720

I'm not sure if this is intentional or just an oversight,[^1] but for the purposes of this PR, I guess you can just use `callPackage` since we don't have access to a `callPackages` in the python scope.

[^1]: cc`makeScopeWithSplicing'` author: @Ericson2314
