From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffi: 1.17.1 -> 2.0.0
Date: Sat, 04 Oct 2025 13:12:23 +0000
Message-ID: <445749.rc2403969138@nixpkgs.nixlore.dev>
In-Reply-To: <445749.patch.3e4b64a501f4@nixpkgs.nixlore.dev>
References: <445749@nixpkgs.nixlore.dev> <445749.patch.3e4b64a501f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445749#discussion_r2403969138
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -1,75 +1,61 @@
> [...]
> +  // (
> +    # for PyPy use its builtin cffi for more highly optimized code
> +    # https://github.com/python-cffi/cffi/discussions/204
> +    if isPyPy then
> +      {
> +        pyproject = false;
> +        dontUnpack = true;
> +      }

Make the whole package `null` for `isPyPy` in `pkgs/top-level/python-packages.nix` instead.
