From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default Rust `checkType` to `debug`
Date: Mon, 16 Feb 2026 16:37:54 +0000
Message-ID: <491095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491095
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `checkType` for Rust packages should be set back to `debug` (or it needs to be able to dynamically adjust for packages with full LTO enabled).

This was changed in https://github.com/NixOS/nixpkgs/pull/82342 to speed up builds by avoiding having to compile libraries for tests twice.

However, many Rust applications now configure full LTO in their release profile, for some random examples: [Cloud Hypervisor](https://github.com/cloud-hypervisor/cloud-hypervisor/blob/16d6a16e5cfc25d5f536ccc3d2affe5b6224e47d/Cargo.toml#L7), [Hyperfine](https://github.com/sharkdp/hyperfine/blob/327d5f4d9107141929f67f062bf9ef59f98b7399/Cargo.toml#L79), [Harper](https://github.com/Automattic/harper/blob/12292d50f10c481dcc97cc70eae93d1bc741fb22/Cargo.toml#L14), [eza](https://github.com/eza-community/eza/blob/08152f891c680f890afa384c2d4012c0eacc025c/Cargo.toml#L155).

For packages which have full LTO enabled - this means that a complete optimization pass is done for both the build and tests. And as this is for all the crates of an application (not just the local ones of the default thin LTO). This effectively doubles the build time of these packages.

With `hyperfine`, the build looks like this:

```shell
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling hyperfine v1.20.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 2m 05s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 2 minutes 5 seconds
Running phase: checkPhase
Executing cargoCheckHook
cargoCheckHook flags: -j 12 --profile release --target x86_64-unknown-linux-gnu --offline --
   ...
   Compiling hyperfine v1.20.0 (/build/source)
   ...
    Finished `release` profile [optimized] target(s) in 2m 51s
```

And with `checkType = "debug"`:

```shell
   Compiling hyperfine v1.20.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 2m 03s
Executing cargoInstallPostBuildHook
...
Running phase: checkPhase
Executing cargoCheckHook
cargoCheckHook flags: -j 12 --profile release --target x86_64-unknown-linux-gnu --offline --
   ...
   Compiling hyperfine v1.20.0 (/build/source)

   Compiling insta v1.43.2
   ...
    Finished `test` profile [unoptimized + debuginfo] target(s) in 1m 19
```

I'd already demoted `vector` to do this as the `checkPhase` takes an absurd amount of time otherwise:

LTO + `checkType = "debug"`:

```shell
   Compiling vector-lib v0.1.0 (/build/source/lib/vector-lib)
    Finished `release` profile [optimized] target(s) in 40m 32s
   ...
   Compiling vector-lib v0.1.0 (/build/source/lib/vector-lib)
    Finished `test` profile [unoptimized + debuginfo] target(s) in 14m 12s
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/debug/deps/vector-fd28f50b31e021ad)
```

LTO + `checkType = "release"`:

```shell
   Compiling vector-lib v0.1.0 (/build/source/lib/vector-lib)
    Finished `release` profile [optimized] target(s) in 40m 30s
   ...
   Compiling mock_instant v0.6.0
    Finished `release` profile [optimized] target(s) in 37m 11s
  ...
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/vector-fa1cedd58338fa96)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491095
