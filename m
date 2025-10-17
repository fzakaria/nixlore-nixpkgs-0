From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaldi: fix cmake 4 compatibility
Date: Fri, 17 Oct 2025 15:09:09 +0000
Message-ID: <452907.rc2440338183@nixpkgs.nixlore.dev>
In-Reply-To: <452907.rc2440199047@nixpkgs.nixlore.dev>
References: <452907@nixpkgs.nixlore.dev> <452907.rc2440199047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452907#discussion_r2440338183
X-GitHub-Login: Sigmanificient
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

@matthiasdotsh This is the recommended way to proceed for fixing cmake failures (see the instruction list in the description of https://github.com/NixOS/nixpkgs/issues/445447). You may ask Grimmauld why this is better, as i cannot answer you with confidence, but i believe that was already  =thoroughly discussed
