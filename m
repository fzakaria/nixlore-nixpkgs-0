From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 14:33:01 +0000
Message-ID: <471851.rc2631331118@nixpkgs.nixlore.dev>
In-Reply-To: <471851.rc2631260856@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.rc2631260856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2631331118
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
> @@ -138,4 +140,32 @@ in
> [...]
> +      "http://broken"
> +    ]
> +    ++ hello.src.urls;
> +    hash = hello.src.outputHash;
> +    postFetch = hello.postFetch or "" + ''
> +      if ! diff -u ${
> +        builtins.toFile "urls-resolved-by-eval" (
> +          lib.concatStringsSep "\n" (lib.concatMap fetchurl.resolveUrl urls) + "\n"

I fixed the formatting and squashed into the relevant commit.
https://github.com/NixOS/nixpkgs/compare/2a8dadeb3b2ab7100236dc91d8cb3a7509e1ebc9..20e08111b55aa19d549b1cf39b2f5d4714f65f47
