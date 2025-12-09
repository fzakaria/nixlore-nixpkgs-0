From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: fix cross build for all `setuptools-rust` based packages
Date: Tue, 09 Dec 2025 03:50:57 +0000
Message-ID: <467817.rc2600986517@nixpkgs.nixlore.dev>
In-Reply-To: <467817.rc2596492546@nixpkgs.nixlore.dev>
References: <467817@nixpkgs.nixlore.dev> <467817.rc2596492546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467817#discussion_r2600986517
X-GitHub-Login: DavHau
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

Good point. Wasn't wuite aware of the setupHook/setupHooks mechanism. Now using the singular `setupHook` attribute
