From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Fri, 15 Aug 2025 16:48:48 +0000
Message-ID: <427944.rc2279474886@nixpkgs.nixlore.dev>
In-Reply-To: <427944.rc2278243197@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.rc2278243197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2279474886
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/triton/default.nix b/pkgs/development/rocm-modules/6/triton/default.nix
> @@ -29,23 +29,13 @@
> [...]
> -        --replace-fail "add_subdirectory(test)" ""
> -      sed -i '/nvidia\|NVGPU\|registerConvertTritonGPUToLLVMPass\|mlir::test::/Id' bin/RegisterTritonDialects.h
> -      sed -i '/TritonTestAnalysis/Id' bin/CMakeLists.txt
> -      substituteInPlace python/setup.py \
> -        --replace-fail 'backends = [*BackendInstaller.copy(["nvidia", "amd"]), *BackendInstaller.copy_externals()]' \
> -        'backends = [*BackendInstaller.copy(["amd"]), *BackendInstaller.copy_externals()]'
> -      find . -type f -exec sed -i 's|[<]cupti.h[>]|"cupti.h"|g' {} +
> -      find . -type f -exec sed -i 's|[<]cuda.h[>]|"cuda.h"|g' {} +

Yeah, https://github.com/triton-lang/triton/pull/5492.
