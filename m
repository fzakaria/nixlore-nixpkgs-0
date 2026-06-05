From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.24 -> 0.0.25
Date: Fri, 05 Jun 2026 18:31:57 +0000
Message-ID: <528484.rc3364630003@nixpkgs.nixlore.dev>
In-Reply-To: <528484.patch.21c91b2da5fb@nixpkgs.nixlore.dev>
References: <528484@nixpkgs.nixlore.dev> <528484.patch.21c91b2da5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528484#discussion_r3364630003
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -143,54 +105,78 @@ stdenv.mkDerivation (
> [...]
> -      cd -
> +    preBuild = ''
> +      # Restore original array form of `pnpmWorkspaces` for use by the build
> +      # script
> +      unset pnpmWorkspaces
> +      declare -ag pnpmWorkspaces
> +      concatTo pnpmWorkspaces __pnpmWorkspaces
> +      unset __pnpmWorkspaces

```suggestion
```
