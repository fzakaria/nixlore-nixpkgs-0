From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm: unbreak flang flags and add GPU OpenMP offloading
Date: Sat, 26 Sep 2026 17:34:28 +0000
Message-ID: <564489.rc4112168339@nixpkgs.nixlore.dev>
In-Reply-To: <564489.patch.2adb5a82e40f@nixpkgs.nixlore.dev>
References: <564489@nixpkgs.nixlore.dev> <564489.patch.2adb5a82e40f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564489#discussion_r4112168339
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -157,6 +159,64 @@ makeScopeWithSplicing' {
> [...]
> +      # extraBuildCommands via -L flags.
> +      gpuOffloadSupport = cudaSupport || rocmSupport;
> +
> +      openmpExtraPackages = lib.optionals gpuOffloadSupport [
> +        targetLlvmPackages.openmp
> +      ];
> +
> +      openmpExtraBuildCommands = lib.optionalString gpuOffloadSupport ''

There is a way to do this more nix than bash instead
