From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix CUDAExecutionProvider loading error
Date: Tue, 30 Jun 2026 21:40:37 +0000
Message-ID: <536479.rc3501990739@nixpkgs.nixlore.dev>
In-Reply-To: <536479.patch.c78f5f413fd0@nixpkgs.nixlore.dev>
References: <536479@nixpkgs.nixlore.dev> <536479.patch.c78f5f413fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536479#discussion_r3501990739
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -134,6 +132,12 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
>      # Patch adapted from https://gitlab.alpinelinux.org/alpine/aports/-/raw/462dfe0eb4b66948fe48de44545cc22bb64fdf9f/community/onnxruntime/0001-Remove-MATH_NO_EXCEPT-macro.patch
>      ./remove-MATH_NO_EXCEPT-macro.patch
> +  ]
> +  # Include additional target_link_libraries needed for cudnn-frontend >= 2.19
> +  # See: https://github.com/microsoft/onnxruntime/pull/28849
> +  # These changes are included in 548ab6e and fc7a9f0 upstream
> +  ++ lib.optionals cudaSupport [
> +    ./nvrtc-link.patch

```suggestion
  ]
  ++ lib.optionals cudaSupport [
    # Include additional target_link_libraries needed for cudnn-frontend >= 2.19
    # See: https://github.com/microsoft/onnxruntime/pull/28849
    # These changes are included in 548ab6e and fc7a9f0 upstream
    ./nvrtc-link.patch
```
Turbo nit (non-blocking).
