From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 14:12:14 +0000
Message-ID: <583190.rc4468587165@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.489bebfa2605@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.489bebfa2605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4468587165
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basis-universal/package.nix b/pkgs/by-name/ba/basis-universal/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "Basis Universal GPU Texture Codec";
> +    homepage = "https://github.com/BinomialLLC/basis_universal";
> +    license = licenses.asl20;
> +    platforms = platforms.all;

`platforms.all` is a lot:
```
[
  "x86_64-linux"
  "aarch64-darwin"
  "aarch64-linux"
  "i686-cygwin"
  "x86_64-cygwin"
  "i686-freebsd"
  "x86_64-freebsd"
  "aarch64-freebsd"
  "aarch64-genode"
  "i686-genode"
  "x86_64-genode"
  "x86_64-solaris"
  "javascript-ghcjs"
  "arc-linux"
  "armv5tel-linux"
  "armv6l-linux"
  "armv7a-linux"
  "armv7l-linux"
  "i686-linux"
  "loongarch64-linux"
  "m68k-linux"
  "sh4-linux"
  "microblaze-linux"
  "microblazeel-linux"
  "mips-linux"
  "mips64-linux"
  "mips64el-linux"
  "mipsel-linux"
  "powerpc-linux"
  "powerpc64-linux"
  "powerpc64le-linux"
  "riscv32-linux"
  "riscv64-linux"
  "s390-linux"
  "s390x-linux"
  "mmix-mmixware"
  "aarch64-netbsd"
  "armv6l-netbsd"
  "armv7a-netbsd"
  "armv7l-netbsd"
  "i686-netbsd"
  "m68k-netbsd"
  "mipsel-netbsd"
  "powerpc-netbsd"
  "riscv32-netbsd"
  "riscv64-netbsd"
  "x86_64-netbsd"
  "aarch64_be-none"
  "aarch64-none"
  "arm-none"
  "armv6l-none"
  "avr-none"
  "i686-none"
  "microblaze-none"
  "microblazeel-none"
  "mips-none"
  "mips64-none"
  "msp430-none"
  "or1k-none"
  "m68k-none"
  "powerpc-none"
  "powerpcle-none"
  "riscv32-none"
  "riscv64-none"
  "rx-none"
  "s390-none"
  "s390x-none"
  "vc4-none"
  "x86_64-none"
  "i686-openbsd"
  "x86_64-openbsd"
  "x86_64-redox"
  "wasm64-wasip1"
  "wasm32-wasip1"
  "aarch64-windows"
  "x86_64-windows"
  "i686-windows"
  "aarch64-uefi"
  "x86_64-uefi"
]
```

so you probably don't mean that :)

README mention linux macos and windows, so I would go for `lib.platforms.unix ++ lib.platforms.windows`
