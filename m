From: "AlecMMiller" <AlecMMiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: _389-ds-base
Date: Sun, 05 Apr 2026 17:34:24 +0000
Message-ID: <507008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507008
X-GitHub-Login: AlecMMiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Attempt to configure ipa via security.ipa
Fails to build, root failure is with _389-ds-base-3.1.3

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/325322505

### Relevant log output

```console
error: Cannot build '/nix/store/vr0ljak9vhmg89k73x7dygkfxdbcdd5p-389-ds-base-3.1.3.drv'.                                                                                                       
       Reason: builder failed with exit code 2.                                                                                                                                                
       Output paths:                                                                                                                                                                           
         /nix/store/qflbcdmaan88ljykvwc907qyfjpl9b6c-389-ds-base-3.1.3                                                                                                                         
       Last 25 log lines:                                                                                                                                                                      
       > build flags: -j22 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash                                                                                               
       > ./ldap/servers/slapd/mkDBErrStrs.py -i ./ldap/servers/slapd/back-ldbm -o .                                                                                                            
       > RUST_BACKTRACE=1 RUSTC_BOOTSTRAP=1 \                                                                                                                                                  
       > CARGO_TARGET_DIR=/build/source/rs/rslapd \                                                                                                                                            
       > SLAPD_DYLIB_DIR=/build/source/ \
       > SLAPD_HEADER_DIR=/build/source/ \
       >        cargo rustc --locked --offline --manifest-path=./src/librslapd/Cargo.toml \
       >     --release --verbose -- -C debuginfo=2 -Clink-arg=-fuse-ld=ld
       > RUST_BACKTRACE=1 RUSTC_BOOTSTRAP=1 \
       > CARGO_TARGET_DIR=/build/source/rs/rnsslapd \
       > SLAPD_DYLIB_DIR=/build/source/ \
       > SLAPD_HEADER_DIR=/build/source/ \
       >       cargo rustc --locked --offline --manifest-path=./src/librnsslapd/Cargo.toml \
       >   --release --verbose -- -C debuginfo=2 -Clink-arg=-fuse-ld=ld
       > error: no matching package named `concread` found
       > location searched: directory source `/build/source/vendor` (which is replacing registry `crates-io`)
       > required by package `librslapd v0.1.0 (/build/source/src/librslapd)`
       > As a reminder, you're using offline mode (--offline) which can sometimes cause surprising resolution failures, if this error is too confusing you may wish to retry without `--offline
`.
       > error: no matching package named `concread` found
       > location searched: directory source `/build/source/vendor` (which is replacing registry `crates-io`)
       > required by package `librslapd v0.1.0 (/build/source/src/librslapd)`
       > As a reminder, you're using offline mode (--offline) which can sometimes cause surprising resolution failures, if this error is too confusing you may wish to retry without `--offline
`.
       > make: *** [Makefile:13428: /build/source/rs/rslapd/release/librslapd.a] Error 101
       > make: *** Waiting for unfinished jobs....
       > make: *** [Makefile:13439: /build/source/rs/rnsslapd/release/librnsslapd.a] Error 101
       For full logs, run:
         nix log /nix/store/vr0ljak9vhmg89k73x7dygkfxdbcdd5p-389-ds-base-3.1.3.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260401.6201e20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/xaknai40sz4yyy5658prwrwmfycj4xvm-source`

### Notify maintainers

@ners 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507008
