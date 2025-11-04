From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python{2,3}Packages.pythonImportChecksHook: use a "clean" $PYTHONPATH
Date: Tue, 04 Nov 2025 18:58:44 +0000
Message-ID: <458558.rc2491737317@nixpkgs.nixlore.dev>
In-Reply-To: <458558.patch.cb18fc610ee1@nixpkgs.nixlore.dev>
References: <458558@nixpkgs.nixlore.dev> <458558.patch.cb18fc610ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458558#discussion_r2491737317
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -396,6 +396,10 @@ let
>  
>        inherit dontWrapPythonPrograms;
>  
> +      preInstall = lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) ''
> +        export cleanPythonPath=${lib.escapeShellArg (lib.concatMapStringsSep ":" (p: "${p}/${python.sitePackages}") (python.pkgs.requiredPythonModules (finalAttrs.propagatedBuildInputs ++ finalAttrs.buildInputs)))}
> +      '';

Should probably move this (and the analog for Python 2) away from `preInstall`, instead just making it an attribute.
