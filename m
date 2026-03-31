From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eprover: fix cross compilation
Date: Tue, 31 Mar 2026 06:29:09 +0000
Message-ID: <504298.rc3013794113@nixpkgs.nixlore.dev>
In-Reply-To: <504298.rc3009108093@nixpkgs.nixlore.dev>
References: <504298@nixpkgs.nixlore.dev> <504298.rc3009108093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504298#discussion_r3013794113
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/eprover/package.nix b/pkgs/by-name/ep/eprover/package.nix
> @@ -29,6 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +  ];
> +
> +  preBuild = ''
> +    makeFlagsArray+=(AR="${stdenv.cc.targetPrefix}ar rcs")
> +  '';
> +

I think the latter and maybe with a comment about spaces would be good.
