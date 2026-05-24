From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpir: change src location to GitHub
Date: Sun, 24 May 2026 11:40:38 +0000
Message-ID: <523039.rc3294371618@nixpkgs.nixlore.dev>
In-Reply-To: <523039.patch.8dbd5a662833@nixpkgs.nixlore.dev>
References: <523039@nixpkgs.nixlore.dev> <523039.patch.8dbd5a662833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523039#discussion_r3294371618
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpir/package.nix b/pkgs/by-name/mp/mpir/package.nix
> @@ -20,12 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  src = fetchurl {
> -    url = "https://mpir.org/mpir-${finalAttrs.version}.tar.bz2";
> -    sha256 = "1fvmhrqdjs925hzr2i8bszm50h00gwsh17p2kn2pi51zrxck9xjj";
> +  src = fetchFromGitHub {
> +    owner = "wbhart";
> +    repo = "mpir";
> +    tag = "mpir-${finalAttrs.version}";
> +    hash = "sha256-Q5P3N2w6NX+s5Fu3obTDOg+tEAWnAMDgbRlzFTpolmg=";

While at it, I'd move the `src` & `patches` attributes upwards - near `pname` & `version`, as the latter two are strongly tied to the first two.
