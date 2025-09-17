From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ci.eval.compare: extend the performance comparison script
Date: Wed, 17 Sep 2025 18:01:51 +0000
Message-ID: <443620.rc2356321115@nixpkgs.nixlore.dev>
In-Reply-To: <443620.rc2355079613@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev> <443620.rc2355079613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620#discussion_r2356321115
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
> @@ -41,23 +41,36 @@ def flatten_data(json_data: dict) -> dict:
> [...]
>      """
> -    Loads all stats JSON files in the specified directory and extracts metrics.
> +    Loads all stats JSON files in the specified file or directory and extracts metrics.
> +    These stats JSON files are created by Nix when the `NIX_SHOW_STATS` environment variable is set.
> +
> +    If the provided path is a directory, it must have the structure $path/$system/$stats,
> +    where $path is the provided path, $system is some system from `lib.systems.examples`,
> +    and $stats is a stats JSON file.

That's what I initially thought, but it's only sort of true. `lib.systems.doubles` isn't the doubles themselves, but a collection of attrsets that _contain_ doubles. Regardless, I'll edit this to reflect that.

Full listing of the information architecture here.
<pre>
$ nix-instantiate --strict --json --eval -A lib.systems.doubles | jq -r .
{
  "aarch": [
    "aarch64-darwin",
    "aarch64-freebsd",
    "aarch64-genode",
    "aarch64-linux",
    "armv5tel-linux",
    "armv6l-linux",
    "armv7a-linux",
    "armv7l-linux",
    "aarch64-netbsd",
    "armv6l-netbsd",
    "armv7a-netbsd",
    "armv7l-netbsd",
    "aarch64_be-none",
    "aarch64-none",
    "arm-none",
    "armv6l-none",
    "aarch64-windows"
  ],
  "aarch64": [
    "aarch64-darwin",
    "aarch64-freebsd",
    "aarch64-genode",
    "aarch64-linux",
    "aarch64-netbsd",
    "aarch64_be-none",
    "aarch64-none",
    "aarch64-windows"
  ],
  "all": [
    "i686-cygwin",
    "x86_64-cygwin",
    "x86_64-darwin",
    "aarch64-darwin",
    "i686-freebsd",
    "x86_64-freebsd",
    "aarch64-freebsd",
    "aarch64-genode",
    "i686-genode",
    "x86_64-genode",
    "x86_64-solaris",
    "javascript-ghcjs",
    "aarch64-linux",
    "armv5tel-linux",
    "armv6l-linux",
    "armv7a-linux",
    "armv7l-linux",
    "i686-linux",
    "loongarch64-linux",
    "m68k-linux",
    "microblaze-linux",
    "microblazeel-linux",
    "mips-linux",
    "mips64-linux",
    "mips64el-linux",
    "mipsel-linux",
    "powerpc-linux",
    "powerpc64-linux",
    "powerpc64le-linux",
    "riscv32-linux",
    "riscv64-linux",
    "s390-linux",
    "s390x-linux",
    "x86_64-linux",
    "mmix-mmixware",
    "aarch64-netbsd",
    "armv6l-netbsd",
    "armv7a-netbsd",
    "armv7l-netbsd",
    "i686-netbsd",
    "m68k-netbsd",
    "mipsel-netbsd",
    "powerpc-netbsd",
    "riscv32-netbsd",
    "riscv64-netbsd",
    "x86_64-netbsd",
    "aarch64_be-none",
    "aarch64-none",
    "arm-none",
    "armv6l-none",
    "avr-none",
    "i686-none",
    "microblaze-none",
    "microblazeel-none",
    "mips-none",
    "mips64-none",
    "msp430-none",
    "or1k-none",
    "m68k-none",
    "powerpc-none",
    "powerpcle-none",
    "riscv32-none",
    "riscv64-none",
    "rx-none",
    "s390-none",
    "s390x-none",
    "vc4-none",
    "x86_64-none",
    "i686-openbsd",
    "x86_64-openbsd",
    "x86_64-redox",
    "wasm64-wasi",
    "wasm32-wasi",
    "aarch64-windows",
    "x86_64-windows",
    "i686-windows"
  ],
  "arm": [
    "armv5tel-linux",
    "armv6l-linux",
    "armv7a-linux",
    "armv7l-linux",
    "armv6l-netbsd",
    "armv7a-netbsd",
    "armv7l-netbsd",
    "arm-none",
    "armv6l-none"
  ],
  "armv7": [
    "armv7a-linux",
    "armv7l-linux",
    "armv7a-netbsd",
    "armv7l-netbsd"
  ],
  "bigEndian": [
    "m68k-linux",
    "microblaze-linux",
    "mips-linux",
    "mips64-linux",
    "powerpc-linux",
    "powerpc64-linux",
    "s390-linux",
    "s390x-linux",
    "mmix-mmixware",
    "m68k-netbsd",
    "powerpc-netbsd",
    "aarch64_be-none",
    "microblaze-none",
    "mips-none",
    "mips64-none",
    "or1k-none",
    "m68k-none",
    "powerpc-none",
    "s390-none",
    "s390x-none"
  ],
  "cygwin": [
    "i686-cygwin",
    "x86_64-cygwin"
  ],
  "darwin": [
    "x86_64-darwin",
    "aarch64-darwin"
  ],
  "embedded": [
    "aarch64_be-none",
    "aarch64-none",
    "arm-none",
    "armv6l-none",
    "avr-none",
    "i686-none",
    "microblaze-none",
    "microblazeel-none",
    "mips-none",
    "mips64-none",
    "msp430-none",
    "or1k-none",
    "m68k-none",
    "powerpc-none",
    "powerpcle-none",
    "riscv32-none",
    "riscv64-none",
    "rx-none",
    "s390-none",
    "s390x-none",
    "vc4-none",
    "x86_64-none"
  ],
  "freebsd": [
    "i686-freebsd",
    "x86_64-freebsd",
    "aarch64-freebsd"
  ],
  "genode": [
    "aarch64-genode",
    "i686-genode",
    "x86_64-genode"
  ],
  "gnu": [
    "aarch64-linux",
    "i686-linux",
    "loongarch64-linux",
    "m68k-linux",
    "microblaze-linux",
    "microblazeel-linux",
    "mips-linux",
    "mips64-linux",
    "mips64el-linux",
    "mipsel-linux",
    "powerpc-linux",
    "powerpc64le-linux",
    "riscv32-linux",
    "riscv64-linux",
    "s390-linux",
    "s390x-linux",
    "x86_64-linux",
    "armv5tel-linux",
    "armv6l-linux",
    "armv7a-linux",
    "armv7l-linux",
    "powerpc64-linux"
  ],
  "i686": [
    "i686-cygwin",
    "i686-freebsd",
    "i686-genode",
    "i686-linux",
    "i686-netbsd",
    "i686-none",
    "i686-openbsd",
    "i686-windows"
  ],
  "illumos": [
    "x86_64-solaris"
  ],
  "js": [
    "javascript-ghcjs"
  ],
  "linux": [
    "aarch64-linux",
    "armv5tel-linux",
    "armv6l-linux",
    "armv7a-linux",
    "armv7l-linux",
    "i686-linux",
    "loongarch64-linux",
    "m68k-linux",
    "microblaze-linux",
    "microblazeel-linux",
    "mips-linux",
    "mips64-linux",
    "mips64el-linux",
    "mipsel-linux",
    "powerpc-linux",
    "powerpc64-linux",
    "powerpc64le-linux",
    "riscv32-linux",
    "riscv64-linux",
    "s390-linux",
    "s390x-linux",
    "x86_64-linux"
  ],
  "littleEndian": [
    "i686-cygwin",
    "x86_64-cygwin",
    "x86_64-darwin",
    "aarch64-darwin",
    "i686-freebsd",
    "x86_64-freebsd",
    "aarch64-freebsd",
    "aarch64-genode",
    "i686-genode",
    "x86_64-genode",
    "x86_64-solaris",
    "javascript-ghcjs",
    "aarch64-linux",
    "armv5tel-linux",
    "armv6l-linux",
    "armv7a-linux",
    "armv7l-linux",
    "i686-linux",
    "loongarch64-linux",
    "microblazeel-linux",
    "mips64el-linux",
    "mipsel-linux",
    "powerpc64le-linux",
    "riscv32-linux",
    "riscv64-linux",
    "x86_64-linux",
    "aarch64-netbsd",
    "armv6l-netbsd",
    "armv7a-netbsd",
    "armv7l-netbsd",
    "i686-netbsd",
    "mipsel-netbsd",
    "riscv32-netbsd",
    "riscv64-netbsd",
    "x86_64-netbsd",
    "aarch64-none",
    "arm-none",
    "armv6l-none",
    "i686-none",
    "microblazeel-none",
    "msp430-none",
    "powerpcle-none",
    "riscv32-none",
    "riscv64-none",
    "rx-none",
    "vc4-none",
    "x86_64-none",
    "i686-openbsd",
    "x86_64-openbsd",
    "x86_64-redox",
    "wasm64-wasi",
    "wasm32-wasi",
    "aarch64-windows",
    "x86_64-windows",
    "i686-windows"
  ],
  "loongarch64": [
    "loongarch64-linux"
  ],
  "m68k": [
    "m68k-linux",
    "m68k-netbsd",
    "m68k-none"
  ],
  "microblaze": [
    "microblaze-linux",
    "microblazeel-linux",
    "microblaze-none",
    "microblazeel-none"
  ],
  "mips": [
    "mips-linux",
    "mips64-linux",
    "mips64el-linux",
    "mipsel-linux",
    "mipsel-netbsd",
    "mips-none",
    "mips64-none"
  ],
  "mmix": [
    "mmix-mmixware"
  ],
  "netbsd": [
    "aarch64-netbsd",
    "armv6l-netbsd",
    "armv7a-netbsd",
    "armv7l-netbsd",
    "i686-netbsd",
    "m68k-netbsd",
    "mipsel-netbsd",
    "powerpc-netbsd",
    "riscv32-netbsd",
    "riscv64-netbsd",
    "x86_64-netbsd"
  ],
  "none": [],
  "openbsd": [
    "i686-openbsd",
    "x86_64-openbsd"
  ],
  "or1k": [
    "or1k-none"
  ],
  "power": [
    "powerpc-linux",
    "powerpc64-linux",
    "powerpc64le-linux",
    "powerpc-netbsd",
    "powerpc-none",
    "powerpcle-none"
  ],
  "redox": [
    "x86_64-redox"
  ],
  "riscv": [
    "riscv32-linux",
    "riscv64-linux",
    "riscv32-netbsd",
    "riscv64-netbsd",
    "riscv32-none",
    "riscv64-none"
  ],
  "riscv32": [
    "riscv32-linux",
    "riscv32-netbsd",
    "riscv32-none"
  ],
  "riscv64": [
    "riscv64-linux",
    "riscv64-netbsd",
    "riscv64-none"
  ],
  "rx": [
    "rx-none"
  ],
  "s390": [
    "s390-linux",
    "s390x-linux",
    "s390-none",
    "s390x-none"
  ],
  "s390x": [
    "s390x-linux",
    "s390x-none"
  ],
  "unix": [
    "i686-cygwin",
    "x86_64-cygwin",
    "x86_64-darwin",
    "aarch64-darwin",
    "i686-freebsd",
    "x86_64-freebsd",
    "aarch64-freebsd",
    "x86_64-solaris",
    "aarch64-linux",
    "armv5tel-linux",
    "armv6l-linux",
    "armv7a-linux",
    "armv7l-linux",
    "i686-linux",
    "loongarch64-linux",
    "m68k-linux",
    "microblaze-linux",
    "microblazeel-linux",
    "mips-linux",
    "mips64-linux",
    "mips64el-linux",
    "mipsel-linux",
    "powerpc-linux",
    "powerpc64-linux",
    "powerpc64le-linux",
    "riscv32-linux",
    "riscv64-linux",
    "s390-linux",
    "s390x-linux",
    "x86_64-linux",
    "aarch64-netbsd",
    "armv6l-netbsd",
    "armv7a-netbsd",
    "armv7l-netbsd",
    "i686-netbsd",
    "m68k-netbsd",
    "mipsel-netbsd",
    "powerpc-netbsd",
    "riscv32-netbsd",
    "riscv64-netbsd",
    "x86_64-netbsd",
    "i686-openbsd",
    "x86_64-openbsd",
    "x86_64-redox"
  ],
  "vc4": [
    "vc4-none"
  ],
  "wasi": [
    "wasm64-wasi",
    "wasm32-wasi"
  ],
  "windows": [
    "i686-cygwin",
    "x86_64-cygwin",
    "aarch64-windows",
    "x86_64-windows",
    "i686-windows"
  ],
  "x86": [
    "i686-cygwin",
    "x86_64-cygwin",
    "x86_64-darwin",
    "i686-freebsd",
    "x86_64-freebsd",
    "i686-genode",
    "x86_64-genode",
    "x86_64-solaris",
    "i686-linux",
    "x86_64-linux",
    "i686-netbsd",
    "x86_64-netbsd",
    "i686-none",
    "x86_64-none",
    "i686-openbsd",
    "x86_64-openbsd",
    "x86_64-redox",
    "x86_64-windows",
    "i686-windows"
  ],
  "x86_64": [
    "x86_64-cygwin",
    "x86_64-darwin",
    "x86_64-freebsd",
    "x86_64-genode",
    "x86_64-solaris",
    "x86_64-linux",
    "x86_64-netbsd",
    "x86_64-none",
    "x86_64-openbsd",
    "x86_64-redox",
    "x86_64-windows"
  ]
}
</pre>
