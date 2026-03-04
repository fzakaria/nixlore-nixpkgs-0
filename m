From: "haenoe" <haenoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: 0.9.15 -> 0.10.3
Date: Wed, 04 Mar 2026 11:59:00 +0000
Message-ID: <495824.rc2883410190@nixpkgs.nixlore.dev>
In-Reply-To: <495824.patch.5c6898b57bbf@nixpkgs.nixlore.dev>
References: <495824@nixpkgs.nixlore.dev> <495824.patch.5c6898b57bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495824#discussion_r2883410190
X-GitHub-Login: haenoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpf-linker/package.nix b/pkgs/by-name/bp/bpf-linker/package.nix
> @@ -1,40 +1,45 @@
> [...]
>    ];
>  
> +  patches = [
> +    ./remove-sysroot-override.patch
> +    ./override-libllvm-location.patch
> +  ];
> +
> +  env.LLVM_LIB_PATH = "${lib.getLib rustc.llvm}/lib";

Is this correctly set to the `hostPlatform`s version of the llvm library, because I added `rustc.llvm.lib` to `buildInputs`?
