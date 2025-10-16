From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages.hipblaslt: massively reduce peak disk space usage
Date: Thu, 16 Oct 2025 15:02:24 +0000
Message-ID: <451188.rc2436382729@nixpkgs.nixlore.dev>
In-Reply-To: <451188.rc2436320809@nixpkgs.nixlore.dev>
References: <451188@nixpkgs.nixlore.dev> <451188.rc2436320809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451188#discussion_r2436382729
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
> @@ -86,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
>    env.ROCM_PATH = "${clr}";
>    env.TENSILE_ROCM_ASSEMBLER_PATH = lib.getExe' clr "amdclang++";
>    env.TENSILE_GEN_ASSEMBLY_TOOLCHAIN = lib.getExe' clr "amdclang++";
> +  env.LD_PRELOAD = "${jemalloc}/lib/libjemalloc.so";

Well it's just for the duration of the build AFAICT. If it's to affect the existing tooling in the store we'd either need to apply it always, build a second copy that has it patchelf-ed, or a wrapper which sets LD_PRELOAD.

IMO a comment explaining the benefits and maybe using `lib.getLib` would be sufficient tweaks

```suggestion
  # has around x improvement (or y benefit) when running z
  env.LD_PRELOAD = "${lib.getLib jemalloc}/lib/libjemalloc.so";
```

I'd say `stdenv.hostPlatform.extensions.sharedLibrary` would be unnecessary being linux only but could also be included
