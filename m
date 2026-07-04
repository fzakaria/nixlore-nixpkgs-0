From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyprojectVersionPatchHook: init
Date: Sat, 04 Jul 2026 17:35:53 +0000
Message-ID: <537886.rc3523601848@nixpkgs.nixlore.dev>
In-Reply-To: <537886.rc3523579953@nixpkgs.nixlore.dev>
References: <537886@nixpkgs.nixlore.dev> <537886.rc3523579953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537886#discussion_r3523601848
X-GitHub-Login: mweinelt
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

~~Yeah, but scoped per hook. And the hook can define whatever it needs as the interpreter, or we'd have a global variable instead.~~

Nvm, I misremembered that.
