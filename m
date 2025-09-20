From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sat, 20 Sep 2025 17:44:20 +0000
Message-ID: <440950.rc2365737961@nixpkgs.nixlore.dev>
In-Reply-To: <440950.patch.00a877b5bfbd@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.patch.00a877b5bfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2365737961
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -72,17 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>      defaultCargoTestFlags="$cargoTestFlags"
>  
> -    # Some tests with the `compio` runtime expect io_uring support but that
> -    # is disabled in the Nix sandbox and the tests fail because they can't
> -    # run in the sandbox. Ideally, the `compio` crate should fallback to a
> -    # non-io_uring runtime but for some reason, that doesn't happen.
> -    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files -- \

The line `cargoTestFlags="$defaultCargoTestFlags --package cosmic-files` was removed. This means that _both_ apps' tests (for `cosmic-files` and `cosmic-files-applet`) run here, instead of separately. Since there's no real need to run both apps' tests separately, should we just consolidate them by removing the explicit specification of running tests for `cosmic-files-applet`?
