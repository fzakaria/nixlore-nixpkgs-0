From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flang: can't compile
Date: Tue, 05 May 2026 11:12:52 +0000
Message-ID: <516651.c4378691635@nixpkgs.nixlore.dev>
In-Reply-To: <516651@nixpkgs.nixlore.dev>
References: <516651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516651#issuecomment-4378691635
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. The root cause is that on 25.11 `flang` is shipped as the bare binary and is not run through `cc-wrapper`, so `NIX_LDFLAGS` (which would inject `-L<glibc>/lib` and `-L<gcc-libs>/lib`) never reaches the linker — hence the bare-named `Scrt1.o` / `crti.o` / `crtbeginS.o` cannot be located.

This is being fixed by #452306. The PR is large and touches the LLVM/clang package set, so it will take some time to land. As a workaround on current 25.11, you can either invoke the linker manually or use `gfortran` instead.
