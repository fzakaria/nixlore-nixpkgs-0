From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonMetadataCheckHook: init
Date: Wed, 17 Jun 2026 20:55:28 +0000
Message-ID: <532778.rc3431398727@nixpkgs.nixlore.dev>
In-Reply-To: <532778.patch.006c7936a2e9@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev> <532778.patch.006c7936a2e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778#discussion_r3431398727
X-GitHub-Login: Sigmanificient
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

```suggestion
      meta = {
        license = lib.license.mit;
        // consider maintainers = with lib.maintainers [ dotlambda ];
      };
    } ./python-metadata-check-hook.sh
```
