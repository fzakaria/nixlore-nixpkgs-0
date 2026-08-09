From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.16.1 -> 2.17.1
Date: Sun, 09 Aug 2026 17:08:59 +0000
Message-ID: <550559.rc3744575328@nixpkgs.nixlore.dev>
In-Reply-To: <550559.patch.0dbed1c37f64@nixpkgs.nixlore.dev>
References: <550559@nixpkgs.nixlore.dev> <550559.patch.0dbed1c37f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550559#discussion_r3744575328
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
> @@ -184,6 +206,7 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
>  
>    buildInputs = [
>      cudaPackages.cuda_cudart # cuda_runtime.h
> +    cudaPackages.cuda_nvcc # crt/host_config.h; even though we include this in nativeBuildInputs, it's needed here too

Ugh, I really gotta figure out how to cleanly propagate the include without the rest of the toolchain.
