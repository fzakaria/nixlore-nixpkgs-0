From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix cuda build
Date: Wed, 29 Jul 2026 20:34:04 +0000
Message-ID: <547077.rc3677850897@nixpkgs.nixlore.dev>
In-Reply-To: <547077.patch.8dd979fe72c8@nixpkgs.nixlore.dev>
References: <547077@nixpkgs.nixlore.dev> <547077.patch.8dd979fe72c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547077#discussion_r3677850897
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -131,6 +132,15 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
>      ./remove-MATH_NO_EXCEPT-macro.patch
> +  ]
> +  ++ lib.optionals cudaSupport [
> +    # Drop the orphaned ShardedMoE CUDA contrib op, whose ft_moe backend was removed upstream
> +    # Fix submitted upstream: https://github.com/microsoft/onnxruntime/pull/31139
> +    (fetchpatch {
> +      name = "drop-orphaned-sharded-moe";
> +      url = "https://github.com/GaetanLepage/onnxruntime/commit/e59fb53dd761638670f0b369003e6c9e08070591.patch";

I think it's currently recommended to vendor unmerged patches.
