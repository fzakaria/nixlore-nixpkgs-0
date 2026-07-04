From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyprojectVersionPatchHook: init
Date: Sat, 04 Jul 2026 17:25:23 +0000
Message-ID: <537886.rc3523589368@nixpkgs.nixlore.dev>
In-Reply-To: <537886.rc3523579953@nixpkgs.nixlore.dev>
References: <537886@nixpkgs.nixlore.dev> <537886.rc3523579953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537886#discussion_r3523589368
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -143,6 +143,24 @@ in
> [...]
>        };
>  
> +  pyprojectVersionPatchHook = callPackage (
> +    { makePythonHook }:
> +    makePythonHook {
> +      name = "pyproject-version-patch-hook.sh";
> +      substitutions = {
> +        pythonWithPackagingAndTomlkit =

We don't technically need it but `pythonInterpreter` is already used in the file to refer to the one without `withPackages`.
