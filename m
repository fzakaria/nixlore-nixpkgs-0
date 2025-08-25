From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Mon, 25 Aug 2025 20:29:31 +0000
Message-ID: <435514.rc2299061545@nixpkgs.nixlore.dev>
In-Reply-To: <435514.rc2291403627@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.rc2291403627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2299061545
X-GitHub-Login: philiptaron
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

https://github.com/NixOS/nixpkgs/issues/404946 might be the issue at the heart of it.
