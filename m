From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: patch bug when compiling with nvcc
Date: Fri, 16 Jan 2026 14:50:56 +0000
Message-ID: <480716.rc2698814619@nixpkgs.nixlore.dev>
In-Reply-To: <480716.patch.47faa61dd216@nixpkgs.nixlore.dev>
References: <480716@nixpkgs.nixlore.dev> <480716.patch.47faa61dd216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480716#discussion_r2698814619
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -58,6 +57,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          hash = "sha256-rIP+Ft/SWVwh9Oy8y8GSUBgP6CtLCLvGmr6nOqmyHhY=";
>        })
> +    ]
> +    ++ lib.optionals (lib.versionAtLeast version "30") [
> +      # workaround nvcc bug in message_lite.h
> +      # https://github.com/protocolbuffers/protobuf/issues/21542
> +      # Caused by: https://github.com/protocolbuffers/protobuf/commit/8f7aab29b21afb89ea0d6e2efeafd17ca71486a9
> +      (fetchpatch {

Please mention onnxruntime with cudaSupport in the comment explicitly, so that people have an example to check whether the patch is still nedeed
