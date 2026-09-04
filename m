From: "sollniss" <sollniss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gnustep: drop toolchain closure
Date: Fri, 04 Sep 2026 02:20:39 +0000
Message-ID: <559551.c5534752169@nixpkgs.nixlore.dev>
In-Reply-To: <559551@nixpkgs.nixlore.dev>
References: <559551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559551#issuecomment-5534752169
X-GitHub-Login: sollniss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dblsaiko 
ProjectCenter is affected.

Closure is 2.3 GiB → 676.3 MiB, dropping clang/gcc/binutils-wrapper/llvm/pkg-config/patchelf, etc with nothing new added. In `GNUstep.conf` only the `NIX_GNUSTEP_SYSTEM_HEADERS` key disappears. `NIX_GNUSTEP_SYSTEM_TOOLS` loses `gnustep-make`, `which`, `patchelf`, `clang-wrapper`, `binutils-wrapper` and keeps `gdb`, `gnumake`, `gnustep-back`, `gnustep-gui`, `gorm`, `gnustep-base`.

But there should be no functional changes:
- Nothing read `NIX_GNUSTEP_SYSTEM_HEADERS` at run time. In `gnustep-base`'s `fixup-paths.patch`, `gnustepSystemHeadersNix` is declared, assigned and destroyed but never used in the `NSSearchPathForDirectoriesInDomains` switch (`gnustep-make`'s patch never mentions it either).
- `ProjectCenter.desktop` uses an absolute `Exec=…-gnustep-make/bin/openapp`, so gnustep-make stays in the closure and launching is unaffected.
- A build never sees the dropped tools. gnustep-make bakes in a bare `CC = clang` resolved from `PATH`, and `NIX_GNUSTEP_SYSTEM_TOOLS` is read in `GNUstep.sh:306`, which a `gmake` build never sources. The `.make` files never touch `PATH`, and the wrapper only sets `GNUSTEP_CONFIG_FILE`.

So building inside ProjectCenter already required a user-supplied toolchain. (`gcc` was never in the config at all)

Additionally, `gnustep-base` has `propagatedNativeBuildInputs = [ gnustep-make ]`, so gnustep-make drops out of the `NIX_GNUSTEP_*` paths in every consumer's config (which is intended). `GNUSTEP_MAKEFILES` is exempted from the filter.
