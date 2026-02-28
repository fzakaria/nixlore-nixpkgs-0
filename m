From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Sat, 28 Feb 2026 08:35:15 +0000
Message-ID: <491124.rc2867246437@nixpkgs.nixlore.dev>
In-Reply-To: <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2867246437
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +
> +  env = {
> +    # NOTE: set LIBCLANG_PATH so bindgen can locate libclang
> +    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
> +
> +    # NOTE: Ensure reproducible builds targeting AVX2-capable CPUs (x86-64-v3)
> +    # This matches the portable AVX2 binaries we ship for other distros
> +    RUSTFLAGS = lib.optionalString (stdenv.hostPlatform == "x86_64-linux") "-C target-cpu=x86-64-v3";

```suggestion
    RUSTFLAGS = lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) "-C target-cpu=x86-64-v3";
```
nit.
