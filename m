From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-machine-learning: fix OpenVINO GPU session loading
Date: Sun, 18 Oct 2026 16:06:23 +0000
Message-ID: <575639.rc4307716791@nixpkgs.nixlore.dev>
In-Reply-To: <575639.patch.2b1c6a6209e0@nixpkgs.nixlore.dev>
References: <575639@nixpkgs.nixlore.dev> <575639.patch.2b1c6a6209e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575639#discussion_r4307716791
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
> @@ -18,6 +20,12 @@ python.pkgs.buildPythonApplication (finalAttrs: {
>  
>    __structuredAttrs = true;
>  
> +  postPatch = ''
> +    substituteInPlace immich_ml/sessions/ort.py \
> +      --replace-fail 'Path(ort.__file__).parent / "capi" / "libopenvino_c.so"' '"${lib.getLib openvino}/lib/libopenvino_c.so"' \

Can this be patched in the onnxruntime package?
