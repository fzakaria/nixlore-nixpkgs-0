From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: remove-references-to cuda llvm
Date: Sat, 25 Jul 2026 21:07:17 +0000
Message-ID: <545412.rc3651038848@nixpkgs.nixlore.dev>
In-Reply-To: <545412.rc3650707503@nixpkgs.nixlore.dev>
References: <545412@nixpkgs.nixlore.dev> <545412.rc3650707503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545412#discussion_r3651038848
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -819,9 +819,10 @@ stdenv.mkDerivation (
>          toStrip =
>            map placeholder (lib.remove "data" finalAttrs.outputs) # We want to keep references to the data dir.
>            ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.stdenv.cc
> +          ++ lib.optional withCudaLLVM buildPackages.clang.cc

Because it's not dependent on the unfree CUDA stack (at least during build time). So it doesn't make sense to hide it behind that flag, if you enable `withCuda` this is not even getting used, and the unfree CUDA stack gets used instead.
