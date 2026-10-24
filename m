From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Sat, 24 Oct 2026 19:10:09 +0000
Message-ID: <572133.rc4368182481@nixpkgs.nixlore.dev>
In-Reply-To: <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev> <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#discussion_r4368182481
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microkit-sdk/package.nix b/pkgs/by-name/mi/microkit-sdk/package.nix
> @@ -0,0 +1,251 @@
> [...]
> +
> +    # Use LLD when CMake links through Clang, including on Darwin.
> +    echo 'set(CMAKE_EXE_LINKER_FLAGS_INIT "-fuse-ld=lld")' >> seL4/llvm.cmake
> +
> +    # Exclude host headers and keep Clang's resource headers out of the closure.
> +    substituteInPlace loader/Makefile monitor/Makefile libmicrokit/Makefile \
> +      --replace-fail '-ffreestanding' \
> +        '-ffreestanding -nostdlibinc -fdebug-prefix-map=${lib.getLib llvmPackages.clang-unwrapped}=/clang'

These kind of improvements would be helpful upstream. I've noted before that the built binaries contain references to source information local to whoever built it; it would be nice to have remap-prefix working upstream.
