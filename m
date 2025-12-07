From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: fix cross build for all `setuptools-rust` based packages
Date: Sun, 07 Dec 2025 18:15:50 +0000
Message-ID: <467817.rc2596495457@nixpkgs.nixlore.dev>
In-Reply-To: <467817.patch.e65630386777@nixpkgs.nixlore.dev>
References: <467817@nixpkgs.nixlore.dev> <467817.patch.e65630386777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467817#discussion_r2596495457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
> @@ -11,7 +12,22 @@
> [...]
> +  targetPackages,
>  }:
> +let
> +  # This setup hook is propagated to build environments which use setuptools-rust as a build-system
> +  # It ensures that the environment is set up correctly for cross compilation
> +  setupHook = makeSetupHook {
> +    name = "setuptools-rust-setup-hook";
> +    substitutions = {

... I guess that would require
```suggestion
  setupHook = replaceVars ./setuptools-rust-hook.sh {
```
