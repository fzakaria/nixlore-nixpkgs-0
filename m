From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: enable structuredAttrs
Date: Thu, 27 Aug 2026 16:10:52 +0000
Message-ID: <551467.c5441908184@nixpkgs.nixlore.dev>
In-Reply-To: <551467@nixpkgs.nixlore.dev>
References: <551467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551467#issuecomment-5441908184
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551467 --package tests.cc-wrapper`
Commit: `df14ed8b022132f6fe867d19b9b00c7f5d1db0c8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.cc-wrapper.gccTests.gccMultiStdenv

  :white_check_mark: 18 packages built:

- tests.cc-wrapper.default
- tests.cc-wrapper.gccTests.gcc13Stdenv
- tests.cc-wrapper.gccTests.gcc14Stdenv
- tests.cc-wrapper.gccTests.gcc15Stdenv
- tests.cc-wrapper.gccTests.gcc16Stdenv
- tests.cc-wrapper.llvmTests.llvmPackages.clang
- tests.cc-wrapper.llvmTests.llvmPackages.libcxx
- tests.cc-wrapper.llvmTests.llvmPackages_18.clang
- tests.cc-wrapper.llvmTests.llvmPackages_18.libcxx
- tests.cc-wrapper.llvmTests.llvmPackages_19.clang
- tests.cc-wrapper.llvmTests.llvmPackages_19.libcxx
- tests.cc-wrapper.llvmTests.llvmPackages_20.clang
- tests.cc-wrapper.llvmTests.llvmPackages_20.libcxx
- tests.cc-wrapper.llvmTests.llvmPackages_22.clang
- tests.cc-wrapper.llvmTests.llvmPackages_22.libcxx
- tests.cc-wrapper.llvmTests.llvmPackages_23.clang
- tests.cc-wrapper.llvmTests.llvmPackages_23.libcxx
- tests.cc-wrapper.supported

---

tests.cc-wrapper.gccTests.gccMultiStdenv
<pre>  --as-needed
  -lgcc_s
  --pop-state
  -lc
  -lgcc
  --push-state
  --as-needed
  -lgcc_s
  --pop-state
  /nix/store/vvmblrybmfdz3g7zgpdg6bn9ixf7krbb-gcc-15.3.0/lib/gcc/x86_64-unknown-linux-gnu/15.3.0/crtendS.o
  /nix/store/ymnfy9ifbxvvjwdscxf6yig08xvwp43a-glibc-multi-2.42-84/lib/crtn.o
extra flags after to /nix/store/xb46bx8b9cmc6c2ll6k0dm4f4kq4s64r-binutils-2.46/bin/ld:
  -rpath
  /nix/store/ymnfy9ifbxvvjwdscxf6yig08xvwp43a-glibc-multi-2.42-84/lib
  -rpath
  /nix/store/36bb7iaffh6r6k1b81xlzi417fkynbak-gcc-15.3.0-lib/lib64
  -rpath
  /nix/store/36bb7iaffh6r6k1b81xlzi417fkynbak-gcc-15.3.0-lib/lib
checking whether sanitizers are fully functional...
./sanitizers: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory</pre>

That failing test is actually failing for me on master as well? It's been [broken on hydra since forever](https://hydra.nixos.org/job/nixpkgs/unstable/tests.cc-wrapper.gccTests.gccMultiStdenv.x86_64-linux/all) too.
