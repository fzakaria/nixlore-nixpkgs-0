From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skidl: fix build
Date: Sun, 12 Jul 2026 20:46:38 +0000
Message-ID: <535053.rc3567091660@nixpkgs.nixlore.dev>
In-Reply-To: <535053.patch.5b08d69612e5@nixpkgs.nixlore.dev>
References: <535053@nixpkgs.nixlore.dev> <535053.patch.5b08d69612e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535053#discussion_r3567091660
X-GitHub-Login: Sigmanificient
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

I think all of this can be done using:
```
  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
```
All least it seems to work for me
