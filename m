From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:18:00 +0000
Message-ID: <440534.rc2326217218@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326217218
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/clang/default.nix b/pkgs/by-name/op/opencl-clang/llvm/clang/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +    (lib.cmakeFeature "CLANG_PSEUDO_GEN" "${tblgen}/bin/clang-pseudo-gen")
> +  ];
> +
> +  postPatch = ''
> +    # Make sure clang passes the correct location of libLTO to ld64
> +    substituteInPlace lib/Driver/ToolChains/Darwin.cpp \
> +      --replace-fail 'StringRef P = llvm::sys::path::parent_path(D.Dir);' 'StringRef P = "${lib.getLib libllvm}";'
> +    (cd tools && ln -s ../../clang-tools-extra extra)

Only relevant for the Clang developer tools, which there’s no reason to build.
