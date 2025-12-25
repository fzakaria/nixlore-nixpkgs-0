From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-rust: fix python version inconsistency
Date: Thu, 25 Dec 2025 12:57:30 +0000
Message-ID: <473299.rc2646989321@nixpkgs.nixlore.dev>
In-Reply-To: <473299.patch.956686248551@nixpkgs.nixlore.dev>
References: <473299@nixpkgs.nixlore.dev> <473299.patch.956686248551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473299#discussion_r2646989321
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
> @@ -44,20 +45,12 @@ buildPythonPackage rec {
> [...]
>    # integrate the setup hook to set up the build environment for cross compilation
>    # this hook is automatically propagated to consumers using setuptools-rust as build-system
> -  #
> -  # Only include the setup hook if targetPackages.python3 is defined.
> -  # targetPackages.python3 is not always available, for example when including
> -  # setuptools-rust via buildInputs instead of nativeBuildInputs or building it directly.
> -  setupHook =
> -    if !(targetPackages ? python3) then

The previous workaround is still needed, I'll add it back
