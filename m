From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-llvm: 7.1.1 -> 7.2.0
Date: Mon, 26 Oct 2026 17:09:43 +0000
Message-ID: <578539.rc4380203738@nixpkgs.nixlore.dev>
In-Reply-To: <578539.patch.4029bcf93343@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev> <578539.patch.4029bcf93343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539#discussion_r4380203738
X-GitHub-Login: kilyanni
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

`pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa` fails to build now. Seems they now half-applied another part. Gonna investigate
