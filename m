From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.5.2 -> 2026.11
Date: Fri, 19 Jun 2026 10:29:33 +0000
Message-ID: <532953.rc3441852123@nixpkgs.nixlore.dev>
In-Reply-To: <532953.patch.81a8a7c7f1a6@nixpkgs.nixlore.dev>
References: <532953@nixpkgs.nixlore.dev> <532953.patch.81a8a7c7f1a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532953#discussion_r3441852123
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
> @@ -101,6 +101,9 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "SLANG_RHI_ENABLE_VULKAN" false)
>      (lib.cmakeBool "SLANG_RHI_ENABLE_METAL" false)
>      (lib.cmakeBool "SLANG_RHI_ENABLE_WGPU" false)
> +    # DXC (DirectX Compiler) fetches/builds external dependencies at build time;
> +    # disable it since we don't have it as a proper nixpkgs dependency
> +    (lib.cmakeBool "SLANG_ENABLE_DXIL" false)

We actually do have it in nixpkgs, but I'm fine with disabling it for now. The comment should be adjusted though.

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/di/directx-shader-compiler/package.nix
