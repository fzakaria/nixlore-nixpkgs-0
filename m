From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonMetadataCheckHook: init
Date: Wed, 17 Jun 2026 23:40:05 +0000
Message-ID: <532778.rc3432088735@nixpkgs.nixlore.dev>
In-Reply-To: <532778.patch.006c7936a2e9@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev> <532778.patch.006c7936a2e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778#discussion_r3432088735
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
> @@ -0,0 +1,22 @@
> [...]
> +  # shellcheck disable=SC2154
> +  pythonMetadataCheckOutput="$out"
> +  if [[ -n "${python-}" ]]; then
> +    echo "Using python specific output \$python for metadata check"
> +    pythonMetadataCheckOutput=$python
> +  fi
> +  PYTHONPATH="$pythonMetadataCheckOutput/@pythonSitePackages@:$PYTHONPATH" \
> +    @pythonInterpreter@ -c 'import sys; from importlib.metadata import version; assert version(sys.argv[1]) == sys.argv[2]' "$pname" "$version"

Do we want to compare using [`packaging.Version`](https://packaging.pypa.io/en/stable/version.html) so that e.g. `1.02` and `1.2` are the same? Some packages use a slightly different format on PyPI vs git tags.
