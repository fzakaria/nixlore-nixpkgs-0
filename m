From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonMetadataCheckHook: init
Date: Wed, 24 Jun 2026 22:42:12 +0000
Message-ID: <532778.rc3470736243@nixpkgs.nixlore.dev>
In-Reply-To: <532778.rc3431398727@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev> <532778.rc3431398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778#discussion_r3470736243
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -343,6 +343,16 @@ in
> [...]
> +  pythonMetadataCheckHook = callPackage (
> +    { makePythonHook }:
> +    makePythonHook {
> +      name = "python-metadata-check-hook.sh";
> +      substitutions = {
> +        inherit pythonCheckInterpreter pythonSitePackages;
> +      };
> +    } ./python-metadata-check-hook.sh

Yeah, we don’t set these on any other hooks… why would we do it for just this one? (I agree with @dotlambda, though.)
