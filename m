From: "kuglee" <kuglee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin regressions from autoconf update on staging-next
Date: Sun, 26 Apr 2026 22:53:28 +0000
Message-ID: <511329.c4323239592@nixpkgs.nixlore.dev>
In-Reply-To: <511329@nixpkgs.nixlore.dev>
References: <511329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511329#issuecomment-4323239592
X-GitHub-Login: kuglee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC seems to be affected as well. At least 9.4.8 is:
```bash
error: Cannot build '/nix/store/csqp7d4a05gyn3yf2xnj6629x5d38qiv-ghc-9.4.8.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/b2gr44xwhsw190ryghrffw1i6q9s5hqf-ghc-9.4.8
         /nix/store/mdpfwj2gyqbwlkkkxbprhxncmb78j7y4-ghc-9.4.8-doc
       Last 25 log lines:
       > configure: Creating links for ghci wrapper
       > configure: done.
       > checking whether #! works in shell scripts... yes
       > configure: $CC is not gcc; assuming it's a reasonably new C compiler
       > checking whether CC supports -no-pie... no
       > checking whether C compiler supports __atomic_ builtins... yes
       > checking whether -latomic is needed for sub-word-sized atomic operations... no
       > checking whether -latomic is needed for 64-bit atomic operations... no
       > checking for extra options to pass gcc when compiling via C...
       > checking whether C compiler has an LLVM back end... yes
       > checking Setting up CFLAGS, LDFLAGS, IGNORE_LINKER_LD_FLAGS and CPPFLAGS... done
       > checking Setting up CONF_CC_OPTS_STAGE0, CONF_GCC_LINKER_OPTS_STAGE0, CONF_LD_LINKER_OPTS_STAGE0 and CONF_CPP_OPTS_STAGE0... done
       > checking Setting up CONF_CC_OPTS_STAGE1, CONF_GCC_LINKER_OPTS_STAGE1, CONF_LD_LINKER_OPTS_STAGE1 and CONF_CPP_OPTS_STAGE1... done
       > checking Setting up CONF_CC_OPTS_STAGE2, CONF_GCC_LINKER_OPTS_STAGE2, CONF_LD_LINKER_OPTS_STAGE2 and CONF_CPP_OPTS_STAGE2... done
       > checking whether ld64 requires -no_fixup_chains... yes
       > checking whether ld64 requires -no_fixup_chains... yes
       > checking whether ld64 requires -no_fixup_chains... yes
       > checking whether ld64 requires -no_fixup_chains... yes
       > checking whether clang supports --target... yes
       > checking whether /nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/bin/cc -std=gnu23 supports --target... yes
       > checking whether /nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/bin/cc -std=gnu23 supports --target... yes
       > checking C++ standard library flavour... libc++
       > checking for linkage against 'c++ c++abi'... failed
       > checking for linkage against 'c++ cxxrt'... failed
       > configure: error: Failed to find C++ standard library
```
