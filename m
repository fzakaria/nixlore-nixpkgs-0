From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{python-sbom,zipremove}: init; python3Packages.pipdeptree: 4.2.9 -> 4.2.14
Date: Thu, 19 Nov 2026 04:03:35 +0000
Message-ID: <589208.rc4624175380@nixpkgs.nixlore.dev>
In-Reply-To: <589208.patch.83226cfc9739@nixpkgs.nixlore.dev>
References: <589208@nixpkgs.nixlore.dev> <589208.patch.83226cfc9739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589208#discussion_r4624175380
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
> @@ -48,9 +59,16 @@ buildPythonPackage (finalAttrs: {
> [...]
>      meson-python
>      ninja
> +    python-sbom
> +    scikit-build-core
> +    setuptools-scm
> +  ]
> +  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
> +    patchelf

should be in `nativeBuildInputs`, as it's not a Python package
