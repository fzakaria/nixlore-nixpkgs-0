From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: fix cross build for all `setuptools-rust` based packages
Date: Mon, 22 Dec 2025 13:33:59 +0000
Message-ID: <467817.rc2639897654@nixpkgs.nixlore.dev>
In-Reply-To: <467817.patch.e65630386777@nixpkgs.nixlore.dev>
References: <467817@nixpkgs.nixlore.dev> <467817.patch.e65630386777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467817#discussion_r2639897654
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
> @@ -40,6 +42,23 @@ buildPythonPackage rec {
> [...]
> +  # targetPackages.python3 is not always available, for example when including
> +  # setuptools-rust via buildInputs instead of nativeBuildInputs or building it directly.
> +  setupHook =
> +    if !(targetPackages ? python3) then
> +      null
> +    else
> +      replaceVars ./setuptools-rust-hook.sh {
> +        pyLibDir = "${targetPackages.python3}/lib/${targetPackages.python3.libPrefix}";

The default version of python is incorrectly introduced here, instead of the correct one corresponding to `python3Packages`.

This is causing `python312Packages.bcrypt` to fail in staging-next, and potentially other packages, because pyo3 tries to use a higher version than current system, resulting in incompatible symbols.
