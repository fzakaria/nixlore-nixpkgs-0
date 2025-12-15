From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.elm-street: fix build, unmark broken
Date: Mon, 15 Dec 2025 21:07:23 +0000
Message-ID: <470951.rc2620850629@nixpkgs.nixlore.dev>
In-Reply-To: <470951.patch.c9e03a8f7076@nixpkgs.nixlore.dev>
References: <470951@nixpkgs.nixlore.dev> <470951.patch.c9e03a8f7076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470951#discussion_r2620850629
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -214346,8 +214346,8 @@ self: {
>      }:
>      mkDerivation {
>        pname = "elm-street";
> -      version = "0.2.2.1";
> -      sha256 = "0hn3fxpmrwb162r8diijg0dp3rpz241nizdcbclq8friii13c3m4";
> +      version = "0.2.2.2";
> +      sha256 = "17b44glmry1cm04jwqgsxvi2kq8jmgccwlinq4r95gs0qlchzllx";

Unfortunately, you can't bump a package's version just like this in this auto-generated file. It will be lost on the next run of hackage2nix immediately.

But that's not a problem - we can easily bump the hackage revision very soon again, at which point the update will be there. We still need this PR to unbreak the package then.

(no action required for now, we can come back to this once we bump hackage)
