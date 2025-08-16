From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: Enable CPU plugin on other architectures
Date: Sat, 16 Aug 2025 12:30:04 +0000
Message-ID: <428463.rc2280404806@nixpkgs.nixlore.dev>
In-Reply-To: <428463.rc2232282622@nixpkgs.nixlore.dev>
References: <428463@nixpkgs.nixlore.dev> <428463.rc2232282622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428463#discussion_r2280404806
X-GitHub-Login: izelnakri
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

@smaeul does this have any consequences for the x86 environments? Seems like this should be rather a fix that needs to happen on openvino repository side. Is there an Issue thread? Let me know if I'm wrong, thats been my first thoughts ;)
