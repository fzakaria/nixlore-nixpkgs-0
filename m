From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: fix static build
Date: Mon, 16 Mar 2026 08:27:29 +0000
Message-ID: <490949.rc2938842031@nixpkgs.nixlore.dev>
In-Reply-To: <490949.rc2934181470@nixpkgs.nixlore.dev>
References: <490949@nixpkgs.nixlore.dev> <490949.rc2934181470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490949#discussion_r2938842031
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
> @@ -75,11 +75,15 @@ stdenv.mkDerivation (finalAttrs: {
>          ])
>        )
>      }"
> +    "SKIP_UTILS=${lib.optionalString stdenv.hostPlatform.isMusl "stdbuf"}"

I did not realize that Static and Musl were different things. Thanks!
