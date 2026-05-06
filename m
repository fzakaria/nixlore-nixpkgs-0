From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.compiler.ghc948: Doesn't build anymore on darwin
Date: Wed, 06 May 2026 13:34:22 +0000
Message-ID: <517311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517311
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

At latest since fdea16057723a4957f29571da8a38cabd255c5fa, ghc948 doesn't build anymore on macOS.

### Steps to reproduce

I don't have a mac, but many of my Haskell projects on Github use the macos runner. They started to fail beginning with the aforementioned commit:

https://github.com/turion/rhine/actions/runs/25388768366/job/74457858607?pr=426

In this job, ghc96 fails to build, which AFAIU is bootstrapped with ghc94.

### Expected behaviour

It just builds. 4bd9165a9165d7b5e33ae57f3eecbcb28fb231c9 is the last known-to-work commit.

### Screenshots

_No response_

### Relevant log output

```console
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
       For full logs, run:
         nix log /nix/store/csqp7d4a05gyn3yf2xnj6629x5d38qiv-ghc-9.4.8.drv
```

### Additional context

I'm not 100% sure whether nix-darwin is used, but after skimming through https://github.com/cachix/install-nix-action I believe that not.

### System metadata

(Not applicable, the build failure appears on a Github runner)

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@guibou @cdepillabout @maralorn @sternenseemann @wolfgangwalther

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517311
