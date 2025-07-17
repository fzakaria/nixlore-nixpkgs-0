From: "brianmay-actions" <brianmay-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gcc15 on aarch64-darwin
Date: Thu, 17 Jul 2025 04:43:25 +0000
Message-ID: <425992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425992
X-GitHub-Login: brianmay-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

nix-shell -p gcc15

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Undefined symbols for architecture arm64:
   "___deregister_frame_info", referenced from:
      -reexported_symbols_list command line option
   "___deregister_frame_info_bases", referenced from:
      -reexported_symbols_list command line option
   "___register_frame_info", referenced from:
      -reexported_symbols_list command line option
   "___register_frame_info_bases", referenced from:
      -reexported_symbols_list command line option
   "___register_frame_info_table", referenced from:
      -reexported_symbols_list command line option
   "___register_frame_info_table_bases", referenced from:
      -reexported_symbols_list command line option
   "___register_frame_table", referenced from:
      -reexported_symbols_list command line option
 ld: symbol(s) not found for architecture arm64
 collect2: error: ld returned 1 exit status
 make[3]: *** [../../../gcc-15.1.0/libgcc/config/t-slibgcc-darwin:143: libgcc_s.1.dylib] Error 1
 make[3]: Leaving directory '/private/tmp/nix-build-gcc-15.1.0.drv-1/build/arm64-apple-darwin/libgcc'
 make[2]: *** [Makefile:17913: all-stage1-target-libgcc] Error 2
 make[2]: Leaving directory '/private/tmp/nix-build-gcc-15.1.0.drv-1/build'
 make[1]: *** [Makefile:23151: stage1-bubble] Error 2
 make[1]: Leaving directory '/private/tmp/nix-build-gcc-15.1.0.drv-1/build'
 make: *** [Makefile:23456: bootstrap] Error 2
 error: builder for '/nix/store/ya0ndlmn8kn7spkzmvrnj2ib9frxvz82-gcc-15.1.0.drv' failed with exit code 2;
        last 25 log lines:
        > done
        > Undefined symbols for architecture arm64:
        >   "___deregister_frame_info", referenced from:
        >      -reexported_symbols_list command line option
        >   "___deregister_frame_info_bases", referenced from:
        >      -reexported_symbols_list command line option
        >   "___register_frame_info", referenced from:
        >      -reexported_symbols_list command line option
        >   "___register_frame_info_bases", referenced from:
        >      -reexported_symbols_list command line option
        >   "___register_frame_info_table", referenced from:
        >      -reexported_symbols_list command line option
        >   "___register_frame_info_table_bases", referenced from:
        >      -reexported_symbols_list command line option
        >   "___register_frame_table", referenced from:
        >      -reexported_symbols_list command line option
        > ld: symbol(s) not found for architecture arm64
        > collect2: error: ld returned 1 exit status
        > make[3]: *** [../../../gcc-15.1.0/libgcc/config/t-slibgcc-darwin:143: libgcc_s.1.dylib] Error 1
        > make[3]: Leaving directory '/private/tmp/nix-build-gcc-15.1.0.drv-1/build/arm64-apple-darwin/libgcc'
        > make[2]: *** [Makefile:17913: all-stage1-target-libgcc] Error 2
        > make[2]: Leaving directory '/private/tmp/nix-build-gcc-15.1.0.drv-1/build'
        > make[1]: *** [Makefile:23151: stage1-bubble] Error 2
        > make[1]: Leaving directory '/private/tmp/nix-build-gcc-15.1.0.drv-1/build'
        > make: *** [Makefile:23456: bootstrap] Error 2
        For full logs, run:
          nix log /nix/store/ya0ndlmn8kn7spkzmvrnj2ib9frxvz82-gcc-15.1.0.drv
 error: 1 dependencies of derivation '/nix/store/pajrac0m99jsnaxkjd61r4q47jfhkjcn-gcc-wrapper-15.1.0.drv' failed to build
```

### Additional context

Can't find job in hydra, web ui keeps crashing.

### System metadata

  - system: `"aarch64-darwin"`
  - host os: `Darwin 24.5.0, macOS 15.5`
  - multi-user?: `yes`
  - sandbox: `no`
  - version: `nix-env (Nix) 2.28.4`
  - channels(root): `"nixpkgs"`
  - nixpkgs: `/nix/store/xhkq3b9faifdzq4k0yc7ahb6ywfbihhp-source`

### Notify maintainers

@Synthetica9 @vcunat @Ericson2314 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425992
