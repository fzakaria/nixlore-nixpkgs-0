From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: 25.10.2 -> 26.04.4
Date: Wed, 01 Jul 2026 00:03:03 +0000
Message-ID: <535746.rc3502485937@nixpkgs.nixlore.dev>
In-Reply-To: <535746.patch.f35bb608fbc4@nixpkgs.nixlore.dev>
References: <535746@nixpkgs.nixlore.dev> <535746.patch.f35bb608fbc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535746#discussion_r3502485937
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
> @@ -20,13 +20,18 @@ let
> [...]
>      repo = "nextflow";
> -    rev = "c03082c9b816774c799660d22c2b56d72218fddc";
> -    hash = "sha256-k8B393GOsU1gs+ZS5x3VZUmz+n8lH8/cmXkpzU301lY=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-U0QHIzIbNe9dxqxhGAxJuskR9183UgGgLZQAGB7TKmo=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  buildInputs = [
    bash
  ];
  
  nativeBuildInputs = [
```
This fixed the `strictDeps` test issue on my machine.  The TLDR is that the `/usr/bin/env bash` shebang in `bin/.nextflow-wrapped` isn't fixed by `patchShebangs` unless `bash` is a `buildInput`.
