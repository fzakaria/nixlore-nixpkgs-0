From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: fix cross compilation
Date: Thu, 29 Oct 2026 23:57:42 +0000
Message-ID: <579360.rc4419126831@nixpkgs.nixlore.dev>
In-Reply-To: <579360.patch.9033bb558569@nixpkgs.nixlore.dev>
References: <579360@nixpkgs.nixlore.dev> <579360.patch.9033bb558569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579360#discussion_r4419126831
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
> @@ -39,8 +39,8 @@ buildRedist (
>      # exist in CuDNN 8.
>      # NOTE: Versions from CUDNN releases have four components.
>      postFixup = lib.optionalString (cudnnAtLeast "8" && cudnnOlder "9") ''
> -      ${lib.getExe patchelf} ''${!outputLib:?}/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
> -      ${lib.getExe patchelf} ''${!outputLib:?}/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
> +      ${lib.getExe buildPackages.patchelf} ''${!outputLib:?}/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so

This should already be in the inputs, unless I missed somewhere in the tens of thousands of lines of unreviewed diffs a change somehow eradicating patchelf from stdenv for cuda specifically, so just use PATH's patchelf without string interpolation?
