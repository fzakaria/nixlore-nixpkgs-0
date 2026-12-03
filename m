From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: enable zstd support
Date: Thu, 03 Dec 2026 11:25:41 +0000
Message-ID: <543183.rc4783964778@nixpkgs.nixlore.dev>
In-Reply-To: <543183.rc4779672506@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev> <543183.rc4779672506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183#discussion_r4783964778
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -522,6 +524,10 @@ stdenv.mkDerivation (
>          # multiple targets.
>          (lib.cmakeFeature "LLVM_BINUTILS_INCDIR" "${libbfd.plugin-api-header}/include")
>        ]
> +      ++ optionals (zstd != null) [
> +        (lib.cmakeFeature "LLVM_ENABLE_ZSTD" "FORCE_ON")

we just built llvm on both dynamic and static configurations on x86_64-linux after dropping these four lines in `cmakeFlags`, and zstd support seems to be working just fine in llvm itself (e.g. llvm-objcopy) and with downstream projects such as lld.
