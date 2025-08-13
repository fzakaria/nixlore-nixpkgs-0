From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 04:00:56 +0000
Message-ID: <433247.rc2272010624@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.a45624c2e224@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.a45624c2e224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2272010624
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/build123d/default.nix b/pkgs/development/python-modules/build123d/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  # For our purposes, lib3mf is functionally equivalent for py-lib3mf.
> +  # build123d has switched over on the main branch, but a release has not been cut yet:
> +  # https://github.com/gumyr/build123d/pull/917
> +  patchPhase = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "py-lib3mf" "lib3mf" \
> +      --replace-fail "ipython >= 8.0.0, < 9" "ipython >= 8.0.0, < 10"

Try using `pythonRelaxDeps = [ "ipython" ];`
