From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skidl: fix build
Date: Sun, 12 Jul 2026 21:10:29 +0000
Message-ID: <535053.rc3567129422@nixpkgs.nixlore.dev>
In-Reply-To: <535053.rc3567091660@nixpkgs.nixlore.dev>
References: <535053@nixpkgs.nixlore.dev> <535053.rc3567091660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535053#discussion_r3567129422
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
> @@ -21,16 +22,29 @@ buildPythonPackage rec {
> [...]
> +
> +    export XDG_DATA_HOME="$TMPDIR/skidl-data"
> +    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
> +    cd "$TMPDIR"
> +    ${python.interpreter} -c "import skidl"
> +
> +    runHook postInstallCheck
> +  '';

I tested this, but `nativeCheckInputs = [ writableTmpDirAsHomeHook ];` is not active with `doCheck = false`, so the import still fails with `HOME=/homeless-shelter`. Using it in `nativeBuildInputs` makes the import succeed, but `pythonImportsCheck` runs from `$out` and leaves `skidl_REPL.log` in the package output. The existing install check runs the import from `$TMPDIR` and keeps the output clean, so I retained it.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
