From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:47:37 +0000
Message-ID: <440534.r3191022053@nixpkgs.nixlore.dev>
In-Reply-To: <440534@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#pullrequestreview-3191022053
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is super excessive – you can do an LLVM + Clang build in a dozen lines if you don’t need the split packages, platform support, and Nixpkgs‐related functionality that leads to most of the complexity of `llvmPackages_*`. See [Cling](https://github.com/NixOS/nixpkgs/blob/1f642e9888c213af26dd21ea27bde10edc832a36/pkgs/by-name/cl/cling/package.nix#L46-L124) and [Swift](https://github.com/NixOS/nixpkgs/blob/1f642e9888c213af26dd21ea27bde10edc832a36/pkgs/development/compilers/swift/compiler/default.nix#L530-L545) for examples.

This could be a single inline `let` that uses the whole monorepo as `src` builds the necessary components in one short derivation. Or, potentially better if it works, you can simply skip setting `CCLANG_BUILD_PREBUILDS` in the `intel-graphics-compiler` build and let it handle building its own LLVM/Clang with [`CCLANG_BUILD_INTREE_LLVM`](https://github.com/intel/intel-graphics-compiler/blob/558c5848a602f6885845ea9cd0b49d1c2832f118/IGC/cmake/igc_find_opencl_clang.cmake#L13). That is likely to be far less code and maintenance burden.
