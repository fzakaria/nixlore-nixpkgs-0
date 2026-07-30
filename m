From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: 1.14.0 -> 1.16.5
Date: Thu, 30 Jul 2026 18:16:35 +0000
Message-ID: <536749.rc3685187693@nixpkgs.nixlore.dev>
In-Reply-To: <536749.rc3684395924@nixpkgs.nixlore.dev>
References: <536749@nixpkgs.nixlore.dev> <536749.rc3684395924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536749#discussion_r3685187693
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
> @@ -78,6 +82,12 @@ buildPythonPackage (finalAttrs: {
>      "--net-pypiserver"
>    ];
>  
> +  preCheck = ''
> +    substituteInPlace tests/test_imports.py \
> +      --replace-fail '"PYTHONPATH": str(root / "src")' \
> +      '"PYTHONPATH": str(root / "src") + os.pathsep + os.environ.get("PYTHONPATH", "")'
> +  '';

Thanks, I’ve replaced it with a patch file and also updated pipx to 1.16.5.
