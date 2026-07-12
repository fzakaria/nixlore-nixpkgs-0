From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skidl: fix build
Date: Sun, 12 Jul 2026 21:20:42 +0000
Message-ID: <535053.rc3567146097@nixpkgs.nixlore.dev>
In-Reply-To: <535053.rc3567091660@nixpkgs.nixlore.dev>
References: <535053@nixpkgs.nixlore.dev> <535053.rc3567091660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535053#discussion_r3567146097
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

It works if you remove the `doCheck = false`, which is fine imho, since it only cause warnings, that or we should remove the check altogether. That custom `installCheckPhase` is not really something we should introduce tbh
