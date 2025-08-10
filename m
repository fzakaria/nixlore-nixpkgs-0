From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cemu-ti: platform changes
Date: Sun, 10 Aug 2025 10:22:25 +0000
Message-ID: <432217.rc2265217987@nixpkgs.nixlore.dev>
In-Reply-To: <432217.rc2264687563@nixpkgs.nixlore.dev>
References: <432217@nixpkgs.nixlore.dev> <432217.rc2264687563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432217#discussion_r2265217987
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cemu-ti/default.nix b/pkgs/applications/science/math/cemu-ti/default.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>        "x86_64-linux"
>        "x86_64-darwin"
>        "aarch64-linux"
> +      "aarch64-darwin"

We are building from source, right? So it doesn't really matter much whether upstream provides builds for other platforms or not.

Listing these platforms explicitly should only really be done when there are reasons inherent in the project that will only make these supported on these specific architectures. If that's not the case, then just set `lib.platforms.unix`.

There is no expectation of "this should work with all unix platforms" connected to it, far from it. Everyone on a non-tier-1 platform (the 4 you have here) will need to work around many other issues anyway.

TLDR: Let's change it to `lib.platforms.unix`.
