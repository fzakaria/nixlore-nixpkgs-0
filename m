From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: Enable CPU plugin on other architectures
Date: Sat, 26 Jul 2025 00:30:32 +0000
Message-ID: <428463.rc2232282622@nixpkgs.nixlore.dev>
In-Reply-To: <428463.patch.154cac2c9a73@nixpkgs.nixlore.dev>
References: <428463@nixpkgs.nixlore.dev> <428463.patch.154cac2c9a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428463#discussion_r2232282622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -93,6 +93,10 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''
> +    substituteInPlace src/plugins/intel_cpu/thirdparty/ComputeLibrary/SConstruct \
> +      --replace-fail 'toolchain_prefix + "ar"' '"${stdenv.cc.cc}/bin/gcc-ar"' \
> +      --replace-fail 'toolchain_prefix + "ranlib"' '"${stdenv.cc.cc}/bin/gcc-ranlib"'

This will definitely not work with clang 😅 Can we use the generic ar and ranlib instead?
