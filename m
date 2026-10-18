From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: enable oneDNN for GPU
Date: Sun, 18 Oct 2026 21:26:30 +0000
Message-ID: <575642.rc4308825179@nixpkgs.nixlore.dev>
In-Reply-To: <575642.patch.5278aebf8a80@nixpkgs.nixlore.dev>
References: <575642@nixpkgs.nixlore.dev> <575642.patch.5278aebf8a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575642#discussion_r4308825179
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (cmakeBool "ENABLE_INTEL_NPU" stdenv.hostPlatform.isx86_64)
>      (cmakeBool "ENABLE_JS" false)
>      (cmakeBool "ENABLE_LTO" (!stdenv.hostPlatform.isAarch64)) # LTO leaks SVE into generic code on ARM (SIGILL); upstream defaults it off there.
> -    (cmakeBool "ENABLE_ONEDNN_FOR_GPU" false)
> +    (cmakeBool "ENABLE_ONEDNN_FOR_GPU" stdenv.hostPlatform.isx86_64)

```suggestion
    (cmakeBool "ENABLE_ONEDNN_FOR_GPU" true)
```

This also works for aarch64-linux.
