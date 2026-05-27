From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: Fix on Darwin
Date: Wed, 27 May 2026 06:06:30 +0000
Message-ID: <524614.rc3308780068@nixpkgs.nixlore.dev>
In-Reply-To: <524614.patch.2c2e2505b9ce@nixpkgs.nixlore.dev>
References: <524614@nixpkgs.nixlore.dev> <524614.patch.2c2e2505b9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524614#discussion_r3308780068
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/directx-shader-compiler/package.nix b/pkgs/by-name/di/directx-shader-compiler/package.nix
> @@ -27,6 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/microsoft/DirectXShaderCompiler/commit/51139f6b1fab7e952c1d845466189f21bafdc517.diff";

This is the commit hash from the PR, not the merged one.

```suggestion
      url = "https://github.com/microsoft/DirectXShaderCompiler/commit/bacbfaa6600f602df5cc33632c2b08d1404c0319.diff";
```
(Same hash, so doesn’t even cause rebuilds)
