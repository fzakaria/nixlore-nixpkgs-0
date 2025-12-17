From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Wed, 17 Dec 2025 23:29:29 +0000
Message-ID: <469437.rc2628963757@nixpkgs.nixlore.dev>
In-Reply-To: <469437.patch.e7dd455b9ded@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.patch.e7dd455b9ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2628963757
X-GitHub-Login: gepbird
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

This no longer needs to be propagated, right? Or are we keeping it for backwards compatibility?
