From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openvino: add npu support
Date: Mon, 17 Aug 2026 00:59:04 +0000
Message-ID: <553041.rc3793268232@nixpkgs.nixlore.dev>
In-Reply-To: <553041.patch.ecb83dbc9492@nixpkgs.nixlore.dev>
References: <553041@nixpkgs.nixlore.dev> <553041.patch.ecb83dbc9492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553041#discussion_r3793268232
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -92,12 +114,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    dontUseSconsCheck = true;
>    dontUseSconsBuild = true;
>    dontUseSconsInstall = true;
>  
> +  preConfigure = lib.optionalString npuSupport ''
> +    export NPU_PLUGIN_COMPILER_ROOT="${npuCompiler}"

Can this be configured via `env.NPU_PLUGIN_COMPILER_ROOT = lib.mkIf ...`?
