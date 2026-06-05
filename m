From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.24 -> 0.0.25
Date: Fri, 05 Jun 2026 18:31:47 +0000
Message-ID: <528484.rc3364629255@nixpkgs.nixlore.dev>
In-Reply-To: <528484.patch.21c91b2da5fb@nixpkgs.nixlore.dev>
References: <528484@nixpkgs.nixlore.dev> <528484.patch.21c91b2da5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528484#discussion_r3364629255
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -143,54 +105,78 @@ stdenv.mkDerivation (
> [...]
> +      declare -ag __pnpmWorkspaces
> +      concatTo __pnpmWorkspaces pnpmWorkspaces
>  
> -      # Upstream bumps package.json versions after tagging releases, then applies
> -      # the same bump in the release workflow before building artifacts.
> -      bun scripts/update-release-package-versions.ts ${finalAttrs.version}
> +      export pnpmWorkspaces="''${pnpmWorkspaces[@]}"
> +    '';

```suggestion
```
