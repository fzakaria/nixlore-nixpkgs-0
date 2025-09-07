From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add uutils-coreutils stdenv (rebased)
Date: Sun, 07 Sep 2025 09:25:36 +0000
Message-ID: <439351.rc2328592906@nixpkgs.nixlore.dev>
In-Reply-To: <439351.rc2328583299@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev> <439351.rc2328583299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351#discussion_r2328592906
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
> @@ -30,6 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-jxjg2RIZaemA6jgfdE1KX8G6c/NWumecoJMFx7dspz8=";
>    };
>  
> +  postPatch = ''
> +    # don't enforce the building of the man page
> +    substituteInPlace GNUmakefile \
> +      --replace 'install: build' 'install:'
> +  '';

Going to revert this
