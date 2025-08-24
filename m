From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Sun, 24 Aug 2025 12:30:34 +0000
Message-ID: <435514.rc2296642464@nixpkgs.nixlore.dev>
In-Reply-To: <435514.rc2291403627@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.rc2291403627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2296642464
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16006,9 +16006,7 @@ with pkgs;
>  
>    xp-pen-deco-01-v2-driver = libsForQt5.xp-pen-deco-01-v2-driver;
>  
> -  newlib = callPackage ../development/misc/newlib { };
> -
> -  newlib-nano = callPackage ../development/misc/newlib {
> +  newlib-nano = newlib.override {

`newlib-nano.override` takes all of `newlib`'s arguments. If you put it behind `callPackage` then it only takes `newlib`.

To be clear this is about the state in the PR vs. the suggestion. In this case it was a `callPackage` before. But we have moved existing overrides like this into `by-name` in a way that's breaking.

I don't think that's a huge issue but it's worth noting.
