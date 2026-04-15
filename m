From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release-haskell.nix: don't test microhs on musl, add hugs
Date: Wed, 15 Apr 2026 21:16:42 +0000
Message-ID: <509877.rc3089417846@nixpkgs.nixlore.dev>
In-Reply-To: <509877.rc3089279183@nixpkgs.nixlore.dev>
References: <509877@nixpkgs.nixlore.dev> <509877.rc3089279183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509877#discussion_r3089417846
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -376,7 +377,10 @@ let
>              "aarch64-darwin"
>            ]
>            {
> -            haskell.compiler = packagePlatforms pkgs.pkgsMusl.haskell.compiler;
> +            haskell.compiler = packagePlatforms (
> +              # hugs doesn't build on musl yet

Yes, microhs can't be bootstrapped because of this. (At least not from source.)
