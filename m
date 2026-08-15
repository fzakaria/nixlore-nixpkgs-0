From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: fix cross-compilation
Date: Sat, 15 Aug 2026 18:59:18 +0000
Message-ID: <544392.rc3790038190@nixpkgs.nixlore.dev>
In-Reply-To: <544392.rc3790005457@nixpkgs.nixlore.dev>
References: <544392@nixpkgs.nixlore.dev> <544392.rc3790005457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544392#discussion_r3790038190
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swig/package.nix b/pkgs/by-name/sw/swig/package.nix
> @@ -20,13 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  env.PCRE2_CONFIG = "${pcre2.dev}/bin/pcre2-config";
>    strictDeps = true;
>    nativeBuildInputs = [
>      autoconf
>      automake
>      libtool
>      bison
> -    pcre2

You could use `buildPackages.targetPackages.pcre2`; see https://github.com/NixOS/nixpkgs/pull/544392#issuecomment-5161137237. Using `pcre2.dev` or `buildPackages.pcre2.dev` won't work as both reference the `pcre2-config` binary from the builder, not the target. IMO both approaches are fine.
