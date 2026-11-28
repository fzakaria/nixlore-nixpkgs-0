From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calver: New package
Date: Sat, 28 Nov 2026 06:42:47 +0000
Message-ID: <594457.c7235470926@nixpkgs.nixlore.dev>
In-Reply-To: <594457@nixpkgs.nixlore.dev>
References: <594457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594457#issuecomment-7235470926
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `x86_64-linux`, I keep getting random test failures under nixpkgs-review.

When running local builds, that only happened when `RUST_BACKTRACE` was set to `full` and randomly when `RUST_BACKTRACE` was set to `1`.

```text
$ nom build github:vpayno/nixpkgs/master-newpkg-rust-calver#calver^* && { tree ./result/ && ./result/bin/calver --version && file ./result/bin/calver; }
unpacking 'github:vpayno/nixpkgs/7cb97b073676fa80183f4b468e65ed0865e3d7a9' into the Git cache
this derivation will be built:
  /nix/store/jkxaa0mix1x2p9gm16asfpixrlfznnmf-calver-1.1.12.drv
calver> building '/nix/store/jkxaa0mix1x2p9gm16asfpixrlfznnmf-calver-1.1.12.drv'
calver> Using versionCheckHook
calver> Running phase: unpackPhase
calver> unpacking source archive /nix/store/v7z275b774lzvf9x75hl5kasjd497v7a-source
calver> source root is source
calver> Executing cargoSetupPostUnpackHook
calver> Finished cargoSetupPostUnpackHook
calver> Running phase: patchPhase
calver> applying patch /nix/store/z1aq6s9rhdwbfnkfx687jvidvqq002iw-calver-use-correct-binary-path-in-tests.patch
calver> patching file src/main.rs
calver> Executing cargoSetupPostPatchHook
calver> Validating consistency between /build/source/Cargo.lock and /build/calver-1.1.12-vendor/Cargo.lock
calver> Finished cargoSetupPostPatchHook
calver> Running phase: updateAutotoolsGnuConfigScriptsPhase
calver> Running phase: configurePhase
calver> Running phase: buildPhase
calver> Executing cargoBuildHook
calver> cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
calver>    Compiling proc-macro2 v1.0.106
...
calver> test integration_tests::test_main_with_git_path_with_matching_tags ... ok
calver>
calver> test result: ok. 93 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s
calver>
calver>    Doc-tests calver
calver>
calver> running 0 tests
calver>
calver> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
calver>
calver> Finished cargoCheckHook
calver> Running phase: installPhase
calver> Executing cargoInstallHook
calver> Finished cargoInstallHook
calver> Running phase: fixupPhase
calver> shrinking RPATHs of ELF executables and libraries in /nix/store/kwnhrsfrvnwi6avky345f2qbr30w2dzr-calver-1.1.12
calver> shrinking /nix/store/kwnhrsfrvnwi6avky345f2qbr30w2dzr-calver-1.1.12/bin/calver
calver> checking for references to /build/ in /nix/store/kwnhrsfrvnwi6avky345f2qbr30w2dzr-calver-1.1.12...
calver> patching script interpreter paths in /nix/store/kwnhrsfrvnwi6avky345f2qbr30w2dzr-calver-1.1.12
calver> stripping (with command strip and flags -S -p) in /nix/store/kwnhrsfrvnwi6avky345f2qbr30w2dzr-calver-1.1.12/bin
calver> Running phase: installCheckPhase
calver> Executing versionCheckPhase
calver> Successfully managed to find version 1.1.12 in the output of the command /nix/store/kwnhrsfrvnwi6avky345f2qbr30w2dzr-calver-1.1.12/bin/calver --version
calver> calver 1.1.12
calver> Finished versionCheckPhase
calver> no Makefile or custom installCheckPhase, doing nothing
┏━ Dependency Graph:
┃ ✔ calver-1.1.12 ⏱ 28s
┣━━━ Builds         
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 0 │ Finished at 23:03:34 after 41s
./result/
└── bin
    └── calver

2 directories, 1 file
calver 1.1.12
./result/bin/calver: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
```
