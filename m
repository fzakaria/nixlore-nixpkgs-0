From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: remove-references-to cuda llvm
Date: Sat, 25 Jul 2026 18:02:11 +0000
Message-ID: <545412.rc3650707503@nixpkgs.nixlore.dev>
In-Reply-To: <545412.patch.dbce7bdf5fee@nixpkgs.nixlore.dev>
References: <545412@nixpkgs.nixlore.dev> <545412.patch.dbce7bdf5fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545412#discussion_r3650707503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -819,9 +819,10 @@ stdenv.mkDerivation (
>          toStrip =
>            map placeholder (lib.remove "data" finalAttrs.outputs) # We want to keep references to the data dir.
>            ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.stdenv.cc
> +          ++ lib.optional withCudaLLVM buildPackages.clang.cc

Why is withCudaLLVM not gated behind withCuda? I noticed this because I cherry-picked this patch and it caused rebuilds even on my none cuda machines.
