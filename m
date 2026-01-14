From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: fix cross build for all `setuptools-rust` based packages
Date: Wed, 14 Jan 2026 10:50:23 +0000
Message-ID: <467817.rc2689950492@nixpkgs.nixlore.dev>
In-Reply-To: <467817.patch.e65630386777@nixpkgs.nixlore.dev>
References: <467817@nixpkgs.nixlore.dev> <467817.patch.e65630386777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467817#discussion_r2689950492
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -442,20 +441,6 @@ in
> [...]
> -    { makePythonHook, setuptools-rust }:
> -    makePythonHook {
> -      name = "setuptools-rust-setup-hook";
> -      propagatedBuildInputs = [ setuptools-rust ];
> -      substitutions = {
> -        pyLibDir = "${python}/lib/${python.libPrefix}";
> -        cargoBuildTarget = stdenv.hostPlatform.rust.rustcTargetSpec;
> -        cargoLinkerVar = stdenv.hostPlatform.rust.cargoEnvVarTarget;

Why didn't you use these variables in the `setputools-rust.setupHook`?
