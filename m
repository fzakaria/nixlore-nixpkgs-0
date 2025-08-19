From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 09:48:40 +0000
Message-ID: <434823.rc2284729466@nixpkgs.nixlore.dev>
In-Reply-To: <434823.rc2284091076@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev> <434823.rc2284091076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#discussion_r2284729466
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-explorer/package.nix b/pkgs/by-name/rt/rtklib-explorer/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +, nix-update-script
> +, blas
> +, lapack
> +, lib
> +, fetchFromGitHub
> +, qt6
> +}:
> +stdenv.mkDerivation rec {

It's entirely fine to keep `rec` at this stage, since there is no consensus. Also `finalAttrs` probably has a small performance penalty on a bigger scale.

Only when you use other stuff than `version`, it might be useful to use the `finalAttrs` pattern do allow better overriding.
