From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shavee: fix missing src
Date: Tue, 23 Dec 2025 02:55:16 +0000
Message-ID: <472203.c3684867307@nixpkgs.nixlore.dev>
In-Reply-To: <472203@nixpkgs.nixlore.dev>
References: <472203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472203#issuecomment-3684867307
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472203
- Attribute: `shavee`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).shavee.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/8rx7xnyn96bazj6mz54rdmd8dbhlcm3b-source.drv
building '/nix/store/8rx7xnyn96bazj6mz54rdmd8dbhlcm3b-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/ashuio/shavee/archive/shavee-v0.7.3.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 38808   0 38808   0     0 73136     0  --:--:-- --:--:-- --:--:-- 73136
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).shavee'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
shavee>    Compiling hmac v0.11.0
shavee>    Compiling sha-1 v0.9.8
shavee>    Compiling digest v0.10.7
shavee>    Compiling aes v0.7.5
shavee>    Compiling block-modes v0.8.1
shavee>    Compiling sha2 v0.10.8
shavee>    Compiling clap v4.4.8
shavee>    Compiling strum_macros v0.25.3
shavee>    Compiling yubico_manager v0.9.0
shavee>    Compiling shavee_core v0.7.3 (/build/source/shavee-core)
shavee>    Compiling shavee_pam v0.7.3 (/build/source/shavee-pam)
shavee>    Compiling shavee v0.7.3 (/build/source/shavee-bin)
shavee>     Finished `release` profile [optimized] target(s) in 27.13s
shavee> Executing cargoInstallPostBuildHook
shavee> Finished cargoInstallPostBuildHook
shavee> Finished cargoBuildHook
shavee> Running phase: checkPhase
shavee> Executing cargoCheckHook
shavee> cargoCheckHook flags: -j 24 --profile release --target x86_64-unknown-linux-gnu --offline -- --skip=filehash::tests::remote_file_hash --skip=filehash::tests::get_filehash_unit_test --skip=args::tests::input_args_check
shavee>    Compiling libc v0.2.150
shavee>    Compiling autocfg v1.1.0
shavee>    Compiling rustix v0.38.25
shavee>    Compiling linux-raw-sys v0.4.11
shavee>    Compiling bitflags v2.4.1
shavee>    Compiling fastrand v2.0.1
shavee>    Compiling fastrand v1.9.0
shavee>    Compiling pin-utils v0.1.0
shavee>    Compiling random-string v1.0.1
shavee>    Compiling memoffset v0.7.1
shavee>    Compiling getrandom v0.2.11
shavee>    Compiling libusb1-sys v0.5.0
shavee>    Compiling libz-sys v1.1.12
shavee>    Compiling openssl-sys v0.9.95
shavee>    Compiling socket2 v0.4.10
shavee>    Compiling nix v0.26.4
shavee>    Compiling rtoolbox v0.0.2
shavee>    Compiling atty v0.2.14
shavee>    Compiling stdio-override v0.1.3
shavee>    Compiling rusb v0.8.1
shavee>    Compiling rpassword v7.3.1
shavee>    Compiling rand_core v0.6.4
shavee>    Compiling rand_chacha v0.3.1
shavee>    Compiling tempfile v3.8.1
shavee>    Compiling rand v0.8.5
shavee>    Compiling curl-sys v0.4.68+curl-8.4.0
shavee>    Compiling curl v0.4.44
shavee>    Compiling yubico_manager v0.9.0
shavee>    Compiling shavee_core v0.7.3 (/build/source/shavee-core)
shavee>    Compiling shavee_pam v0.7.3 (/build/source/shavee-pam)
shavee>    Compiling shavee v0.7.3 (/build/source/shavee-bin)
shavee>     Finished `release` profile [optimized] target(s) in 19.17s
shavee>      Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/shavee-010108e85df4d6d0)
shavee> 
shavee> running 1 test
shavee> test tests::integration_tests ... ok
shavee> 
shavee> test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.22s
shavee> 
shavee>      Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/shavee_core-be374ed306344588)
shavee> 
shavee> running 13 tests
shavee> test logic::tests::generate_salt_test ... ok
shavee> test tests::parse_file_size_arguments_test ... ok
shavee> test zfs::tests::zfs_list_test ... ok
shavee> test zfs::tests::zfs_create_load_unload_key_test ... ok
shavee> test zfs::tests::zfs_mount_umount_test ... ok
shavee> test zfs::tests::zfs_name_validation ... ok
shavee> test zfs::tests::zfs_set_get_property_test ... ok
shavee> test zfs::tests::zfs_to_string_test ... ok
shavee> test filehash::tests::local_file_hash ... ok
shavee> test zfs::tests::dataset_does_not_exists_test ... ok
shavee> test logic::tests::password_mode_hash_test ... ok
shavee> test logic::tests::file_key_calculation_test ... ok
shavee> test password::tests::test_hash_argon2 ... ok
shavee> 
shavee> test result: ok. 13 passed; 0 failed; 0 ignored; 0 measured; 2 filtered out; finished in 0.18s
shavee> 
shavee>      Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/shavee_pam-92a5b888bc7651db)
shavee> 
shavee> running 0 tests
shavee> 
shavee> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
shavee> 
shavee>    Doc-tests shavee_core
shavee> 
shavee> running 0 tests
shavee> 
shavee> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
shavee> 
shavee> Finished cargoCheckHook
shavee> Running phase: installPhase
shavee> Executing cargoInstallHook
shavee> Finished cargoInstallHook
shavee> Running phase: fixupPhase
shavee> shrinking RPATHs of ELF executables and libraries in /nix/store/vqn9vwzbknnh8wri2c8fmngzr9r912c5-shavee-0.7.3
shavee> shrinking /nix/store/vqn9vwzbknnh8wri2c8fmngzr9r912c5-shavee-0.7.3/bin/shavee
shavee> shrinking /nix/store/vqn9vwzbknnh8wri2c8fmngzr9r912c5-shavee-0.7.3/lib/libshavee_pam.so
shavee> checking for references to /build/ in /nix/store/vqn9vwzbknnh8wri2c8fmngzr9r912c5-shavee-0.7.3...
shavee> patching script interpreter paths in /nix/store/vqn9vwzbknnh8wri2c8fmngzr9r912c5-shavee-0.7.3
shavee> stripping (with command strip and flags -S -p) in  /nix/store/vqn9vwzbknnh8wri2c8fmngzr9r912c5-shavee-0.7.3/lib /nix/store/vqn9vwzbknnh8wri2c8fmngzr9r912c5-shavee-0.7.3/bin
```
