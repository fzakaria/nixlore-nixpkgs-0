From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: Enable CPU plugin on other architectures
Date: Sat, 26 Jul 2025 05:47:47 +0000
Message-ID: <428463.rc2232587814@nixpkgs.nixlore.dev>
In-Reply-To: <428463.rc2232282622@nixpkgs.nixlore.dev>
References: <428463@nixpkgs.nixlore.dev> <428463.rc2232282622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428463#discussion_r2232587814
X-GitHub-Login: smaeul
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

No, the GNU toolchain does not install the LTO plugin, so using the prefixed tools is required to understand LTO objects and generate a working static library. See also for example #188544 #384599. A `git grep -w gcc-ar` shows several packages doing the same thing. I suppose the right thing to do is gate the patch behind `stdenv.cc.isGNU`? (LLVM+binutils would need to use `llvm-ar` if that is a supported combination.)
