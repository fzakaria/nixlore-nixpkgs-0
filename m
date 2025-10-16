From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages.hipblaslt: massively reduce peak disk space usage
Date: Thu, 16 Oct 2025 16:34:35 +0000
Message-ID: <451188.rc2436672781@nixpkgs.nixlore.dev>
In-Reply-To: <451188.rc2436320809@nixpkgs.nixlore.dev>
References: <451188@nixpkgs.nixlore.dev> <451188.rc2436320809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451188#discussion_r2436672781
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
> @@ -86,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
>    env.ROCM_PATH = "${clr}";
>    env.TENSILE_ROCM_ASSEMBLER_PATH = lib.getExe' clr "amdclang++";
>    env.TENSILE_GEN_ASSEMBLY_TOOLCHAIN = lib.getExe' clr "amdclang++";
> +  env.LD_PRELOAD = "${jemalloc}/lib/libjemalloc.so";

yeah this is for the allocation hungry build time TensileCreateLibrary processes, not relevant at runtime.

Without jemalloc:
```
Peak memory usage (MB): 31,011.9
Current memory usage (MB): 28,199.3
```

With jemalloc:
```
Peak memory usage (MB): 30,893.7
Current memory usage (MB): 22,695.9
```
