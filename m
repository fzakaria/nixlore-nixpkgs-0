From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 00:35:32 +0000
Message-ID: <469437.rc2629085543@nixpkgs.nixlore.dev>
In-Reply-To: <469437.rc2628963757@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.rc2628963757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2629085543
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -71,12 +72,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +        { ... }@args:
> +        fetchPnpmDeps args
> +        // {
> +          pnpm = pnpm';
> +        };
> +      configHook = pnpmConfigHook.overrideAttrs (prevAttrs: {
> +        propagatedBuildInputs = prevAttrs.propagatedBuildInputs or [ ] ++ [
> +          pnpm'

This is for backwards compatibility, yes. I didn't want to change the semantics of the package level attributes here, so we can backport this safely to 25.11 (except for the commit that deprecates the package attributes)
