From: "Limosine" <Limosine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 15:52:37 +0000
Message-ID: <562613.rc3996738122@nixpkgs.nixlore.dev>
In-Reply-To: <562613.rc3996665570@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev> <562613.rc3996665570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#discussion_r3996738122
X-GitHub-Login: Limosine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -89,16 +80,17 @@ let
> [...]
>      repo = "tuwunel";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-F9zmYanxCZjXBCh3GvSBiPQC6OFyugThq88MLvhLOyA=";
> +    hash = "sha256-MBHChIMNLrP7u8ECRroGiniRGtZGArrpRPfAdkOaOXg=";
>    };
>  
> -  cargoHash = "sha256-TT+dGr3DD9aPWYDxLTYPK0aZpQu64Ja8z+dJJmZQho8=";
> +  cargoTestCommand = "cargo test --lib --bins";

> Only the unit tests run here. The 41 integration targets under src/main/tests each boot a server, which a nix builder cannot support: it has no network, denies io_uring, and offers no resolver configuration. The unit and integ CI jobs run them with those things available. What is left is what the check phase is actually useful for, confirming that the nixpkgs-linked build of our own crates works.

https://github.com/matrix-construct/tuwunel/compare/v1.9.0...v1.9.1#diff-b4b08231ad4154725ea223e7749071af5d05f5b2844f0ff1057164045dc48269
