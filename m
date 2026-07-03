From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js-core: mark as broken on darwin
Date: Fri, 03 Jul 2026 17:56:05 +0000
Message-ID: <529484.rc3521299182@nixpkgs.nixlore.dev>
In-Reply-To: <529484.rc3521295353@nixpkgs.nixlore.dev>
References: <529484@nixpkgs.nixlore.dev> <529484.rc3521295353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529484#discussion_r3521299182
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js-core/package.nix b/pkgs/by-name/ex/extism-js-core/package.nix
> @@ -79,6 +79,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    __structuredAttrs = true;
>  
>    meta = {
> +    # Fails to build on darwin due to libiconv linking failure (ld: library not found for -liconv)
> +    # See https://github.com/NixOS/nixpkgs/pull/523442 for a (failed) attempt at fixing the issue
> +    broken = stdenv.buildPlatform.isDarwin;

@dotlambda The `hostPlatform` is wasi32, not darwin. This fails to build when cross compiling from darwin to wasi
