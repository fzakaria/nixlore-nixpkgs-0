From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-llvm: 7.1.1 -> 7.2.0
Date: Tue, 27 Oct 2026 12:21:49 +0000
Message-ID: <578539.rc4388593338@nixpkgs.nixlore.dev>
In-Reply-To: <578539.rc4380203738@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev> <578539.rc4380203738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539#discussion_r4388593338
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -193,19 +198,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  # needed for compilating to AMD.
> -  # Build `pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa` to check; it fails without this patch.
> -  # TODO: It's likely that we can drop this on the next update.
> -  + lib.optionalString rocmSupport ''
> -    substituteInPlace libclc/CMakeLists.txt \
> -      --replace-fail $'  amdgcn-amd-amdhsa\n' $'  amdgcn-amd-amdhsa\n  amdgcn--amdhsa\n' \
> -      --replace-fail 'set( amdgcn-amd-amdhsa_devices none )' \
> -        $'set( amdgcn-amd-amdhsa_devices none )\nset( amdgcn--amdhsa_devices none )'

Might be related to https://github.com/intel/llvm/issues/23531
