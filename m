From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ffmpy: unbreak build with uv-build >=0.8.0
Date: Fri, 18 Jul 2025 19:56:39 +0000
Message-ID: <426347.rc2216832935@nixpkgs.nixlore.dev>
In-Reply-To: <426347.rc2216814564@nixpkgs.nixlore.dev>
References: <426347@nixpkgs.nixlore.dev> <426347.rc2216814564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426347#discussion_r2216832935
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
> @@ -24,22 +24,28 @@ buildPythonPackage rec {
> [...]
> +      for fname in tests/*.py; do
> +        echo >>"$fname" 'FFmpeg.__init__.__defaults__ = ("ffmpeg", *FFmpeg.__init__.__defaults__[1:])'
> +      done
> +    ''
> +    # uv-build in nixpkgs is now at 0.8.0, which otherwise breaks the constraint set by the package.
> +    + ''
> +      substituteInPlace pyproject.toml \
> +        --replace-fail 'requires = ["uv_build>=0.7.9,<0.8.0"]' 'requires = ["uv_build>=0.8.0,<0.9.0"]'

Excellent point 😄 I can get to it tomorrow evening
