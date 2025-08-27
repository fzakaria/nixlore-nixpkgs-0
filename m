From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serve: init at 14.2.4, dokieli: nodePackages.serve -> serve
Date: Wed, 27 Aug 2025 17:30:33 +0000
Message-ID: <437493.rc2304802047@nixpkgs.nixlore.dev>
In-Reply-To: <437493.patch.0834814d77c6@nixpkgs.nixlore.dev>
References: <437493@nixpkgs.nixlore.dev> <437493.patch.0834814d77c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437493#discussion_r2304802047
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serve/package.nix b/pkgs/by-name/se/serve/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  lib,
> +  makeWrapper,
> +  nodejs,
> +  pnpm,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

Does
```suggestion
buildNpmPackage (finalAttrs: {
```
together with
```nix
npmDeps = null;
npmConfigHook = pnpm.configHook;
```
work? That would allow getting rid of `installPhase`. See e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fi/filebrowser/package.nix
