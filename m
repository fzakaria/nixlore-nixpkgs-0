From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpspeeder: fix crash
Date: Wed, 24 Dec 2025 10:40:34 +0000
Message-ID: <470619.rc2645394494@nixpkgs.nixlore.dev>
In-Reply-To: <470619.rc2643264167@nixpkgs.nixlore.dev>
References: <470619@nixpkgs.nixlore.dev> <470619.rc2643264167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470619#discussion_r2645394494
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udpspeeder/package.nix b/pkgs/by-name/ud/udpspeeder/package.nix
> @@ -18,15 +18,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    echo "const char *gitversion = \"${finalAttrs.version}\";" > git_version.h # From Makefile
> -    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$PWD"
> -  '';
> -
> -  nativeBuildInputs = [
> -    cmake
> +  buildInputs = [
> +    glibc.static

Just tested it, and it seems to work normally to me.
