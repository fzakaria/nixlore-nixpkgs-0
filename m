From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Replace "// optionalAttrs" with nullable attr name
Date: Wed, 06 Aug 2025 18:13:38 +0000
Message-ID: <430969.rc2257928023@nixpkgs.nixlore.dev>
In-Reply-To: <430969.patch.1d4489dc3265@nixpkgs.nixlore.dev>
References: <430969@nixpkgs.nixlore.dev> <430969.patch.1d4489dc3265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430969#discussion_r2257928023
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -556,28 +553,32 @@ let
> [...]
>              inherit outputs;
> -          }
> -          // optionalAttrs (__contentAddressed) {
> -            inherit __contentAddressed;
> +
> +            ${if __contentAddressed then "__contentAddressed" else null} = __contentAddressed;
>              # Provide default values for outputHashMode and outputHashAlgo because
>              # most people won't care about these anyways

This comment needs updating now since it's not obviously in a `__contentAddressed` context.
