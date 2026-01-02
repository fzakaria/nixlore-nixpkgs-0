From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: remove prePatch
Date: Fri, 02 Jan 2026 15:36:12 +0000
Message-ID: <476259.rc2657919820@nixpkgs.nixlore.dev>
In-Reply-To: <476259.patch.64faef22a4cb@nixpkgs.nixlore.dev>
References: <476259@nixpkgs.nixlore.dev> <476259.patch.64faef22a4cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476259#discussion_r2657919820
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/units/package.nix b/pkgs/by-name/un/units/package.nix
> @@ -30,16 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ];
> +  buildInputs = [ readline ];
>  
> -  prePatch = lib.optionalString enableCurrenciesUpdater ''
> +  postPatch = lib.optionalString enableCurrenciesUpdater ''
>      substituteInPlace units_cur \
> -      --replace "#!/usr/bin/env python" ${pythonEnv}/bin/python
> +      --replace-fail "#!/usr/bin/python" "#!${pythonEnv}/bin/python"

```suggestion
      --replace-fail "#!/usr/bin/python" "#!${pythonEnv.interpreter}"
```
