From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maturin: build as Python application/module
Date: Wed, 18 Nov 2026 02:45:39 +0000
Message-ID: <589291.rc4608580678@nixpkgs.nixlore.dev>
In-Reply-To: <589291.patch.db22d856283d@nixpkgs.nixlore.dev>
References: <589291@nixpkgs.nixlore.dev> <589291.patch.db22d856283d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589291#discussion_r4608580678
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
> @@ -36,13 +53,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    # Requires network access, fails in sandbox.
>    doCheck = false;
>  
>    passthru = {
>      tests = {
> -      version = testers.testVersion { package = maturin; };
> -      pyo3 = python3.pkgs.callPackage ./pyo3-test {
> +      version = testers.testVersion { package = finalAttrs.finalPackage; };

We should use `versionCheckHook` instead.
