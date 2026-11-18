From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{python-sbom,zipremove}: init; python3Packages.pipdeptree: 4.2.9 -> 4.2.14
Date: Wed, 18 Nov 2026 02:39:08 +0000
Message-ID: <589208.rc4608540373@nixpkgs.nixlore.dev>
In-Reply-To: <589208.patch.83226cfc9739@nixpkgs.nixlore.dev>
References: <589208@nixpkgs.nixlore.dev> <589208.patch.83226cfc9739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589208#discussion_r4608540373
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
> @@ -5,40 +5,48 @@
> [...]
>  
>    postPatch = ''
>      patchShebangs tools
>  
>      substituteInPlace pyproject.toml \
> -      --replace-fail "meson-python>=0.22.1" meson-python
> +      --replace-fail "meson-python>=0.22.1" "meson-python" \
> +      --replace-fail "\"patchelf>=0.11; sys_platform=='linux'\"," ""

Why do we remove patchelf?
