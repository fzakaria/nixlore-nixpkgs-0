From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: remove unused LLVM and Clang references from closure
Date: Sat, 24 Oct 2026 07:42:49 +0000
Message-ID: <578101.c6381584413@nixpkgs.nixlore.dev>
In-Reply-To: <578101@nixpkgs.nixlore.dev>
References: <578101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578101#issuecomment-6381584413
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here are commands where llvm and clang paths leaked

```
./result/bin/zig clang -### -flto -fuse-ld=bfd \
  -x c /dev/null 2>&1 | rg -- 'LLVMgold|-plugin'
 "ld" "--hash-style=gnu" "--eh-frame-hdr" "-m" "elf_x86_64" "-pie" "-o" "a.out" "Scrt1.o" "crti.o" "crtbeginS.o" "-plugin" "/nix/store/nsgmh9gxbbpg3cla9njjh9qr3akh3f98-llvm-22.1.8-lib/lib/LLVMgold.so" "-plugin-opt=mcpu=x86-64" "/tmp/null-df0dd0.o" "-lgcc" "--as-needed" "-lgcc_s" "--no-as-needed" "-lc" "-lgcc" "--as-needed" "-lgcc_s" "--no-as-needed" "crtendS.o" "crtn.o"


./result/bin/zig clang -### -target x86_64-apple-macos \
  -fuse-ld=/usr/bin/ld -mlinker-version=200 \
  -x c /dev/null 2>&1 | rg -- 'libLTO|-lto_library'
 "ld" "-demangle" "-lto_library" "/nix/store/nsgmh9gxbbpg3cla9njjh9qr3akh3f98-llvm-22.1.8-lib/lib/libLTO.dylib" "-dynamic" "-arch" "x86_64" "-macosx_version_min" "10.4.0" "-mllvm" "-enable-linkonceodr-outlining" "-o" "a.out" "-lcrt1.o" "/tmp/null-a77d0c.o" "-lSystem" "-lgcc_s.1"


 ./result/bin/zig cc -print-resource-dir
/nix/store/5ajx1np9zlq7z6ljqq18sibpzhnjakdw-clang-22.1.8-lib/lib/clang/22

```

I think its probably ok to break, given official published zig binary doesn't produce valid paths for those commands
