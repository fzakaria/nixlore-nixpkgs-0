From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 16:14:42 +0000
Message-ID: <434890.rc2285738106@nixpkgs.nixlore.dev>
In-Reply-To: <434890.rc2284428598@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev> <434890.rc2284428598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#discussion_r2285738106
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -32,7 +33,7 @@
>    ],
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {
> +rustPlatform.buildRustPackage (finalAttrs: rec {

I am calling some of the environment variables in the other env vars so I needed rec. If I put it under the `env {}` attrset then I could move the rec there.
