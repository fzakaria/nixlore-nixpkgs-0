From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaldi: fix cmake 4 compatibility
Date: Fri, 17 Oct 2025 15:05:39 +0000
Message-ID: <452907.rc2440328651@nixpkgs.nixlore.dev>
In-Reply-To: <452907.rc2440199047@nixpkgs.nixlore.dev>
References: <452907@nixpkgs.nixlore.dev> <452907.rc2440199047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452907#discussion_r2440328651
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaldi/package.nix b/pkgs/by-name/ka/kaldi/package.nix
> @@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DBLAS_LIBRARIES=-lblas"
>      "-DLAPACK_LIBRARIES=-llapack"
>      "-DFETCHCONTENT_SOURCE_DIR_OPENFST:PATH=${finalAttrs.passthru.sources.openfst}"
> +    # Fix the build with CMake 4.
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"

Since the upstream kaldi project did not upgrade the version of openfst, I would be more in favor of keeping the diff to kaldi upstream as small as possible and only adjusting the minimum cmake version.

What would be the advantage of patching this directly in openfst instead of the current solution?
