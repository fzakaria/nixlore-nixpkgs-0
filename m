From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix static library path in pkg-config module
Date: Sun, 15 Feb 2026 01:33:03 +0000
Message-ID: <476830.c3902993079@nixpkgs.nixlore.dev>
In-Reply-To: <476830@nixpkgs.nixlore.dev>
References: <476830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476830#issuecomment-3902993079
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might have broken the build on windows - these both work on master and fail after this PR

`nix-build -A pkgsCross.x86_64-cygwin.zlib`
`nix-build -A pkgsCross.ucrt64.zlib`

with
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mssliq64xv9p7hahrkc3lqzrfv09ij9p-zlib-x86_64-pc-cygwin-1.3.1
checking for references to /build/ in /nix/store/mssliq64xv9p7hahrkc3lqzrfv09ij9p-zlib-x86_64-pc-cygwin-1.3.1...
patching script interpreter paths in /nix/store/mssliq64xv9p7hahrkc3lqzrfv09ij9p-zlib-x86_64-pc-cygwin-1.3.1
shrinking RPATHs of ELF executables and libraries in /nix/store/x7zxybfvkcpag7lfij1c4f6yrsb3a7g1-zlib-x86_64-pc-cygwin-1.3.1-dev
checking for references to /build/ in /nix/store/x7zxybfvkcpag7lfij1c4f6yrsb3a7g1-zlib-x86_64-pc-cygwin-1.3.1-dev...
patching script interpreter paths in /nix/store/x7zxybfvkcpag7lfij1c4f6yrsb3a7g1-zlib-x86_64-pc-cygwin-1.3.1-dev
error: builder for '/nix/store/pv7dglxzgdp4622a5qm9rv7ikhbr0ayf-zlib-x86_64-pc-cygwin-1.3.1.drv' failed to produce output path for output 'static' at '/nix/store/pv7dglxzgdp4622a5qm9rv7ikhbr0ayf-zlib-x86_64-pc-cygwin-1.3.1.drv.chroot/root/nix/store/q55d3s1spnndcc1bpzfpmiv4qwykkn93-zlib-x86_64-pc-cygwin-1.3.1-static'
```
