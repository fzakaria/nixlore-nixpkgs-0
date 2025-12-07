From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: fix cross build for all `setuptools-rust` based packages
Date: Sun, 07 Dec 2025 18:13:58 +0000
Message-ID: <467817.rc2596492546@nixpkgs.nixlore.dev>
In-Reply-To: <467817.patch.e65630386777@nixpkgs.nixlore.dev>
References: <467817@nixpkgs.nixlore.dev> <467817.patch.e65630386777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467817#discussion_r2596492546
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
> @@ -40,7 +56,19 @@ buildPythonPackage rec {
> [...]
>  
> +  # integrate the setup hook to set up the build environment for cross compilation
> +  # this hook is automatically propagated to consumers using setuptools-rust as build-system
> +  #
> +  # Only include the setup hook if targetPackages.python3 is defined.
> +  # targetPackages.python3 is not always available, for example when including
> +  # setuptools-rust via buildInputs instead of nativeBuildInputs or building it directly.
> +  postFixup = lib.optionalString (targetPackages ? python3) ''

Can't we use
```suggestion
  setupHooks = lib.optionals (targetPackages ? python3) [
```
?
