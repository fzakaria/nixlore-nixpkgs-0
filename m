From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.7.1 -> 0.13.0
Date: Mon, 27 Jul 2026 16:59:46 +0000
Message-ID: <490008.c5094290833@nixpkgs.nixlore.dev>
In-Reply-To: <490008@nixpkgs.nixlore.dev>
References: <490008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490008#issuecomment-5094290833
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debugged this with Claude; as part of v0.9.0, fedimint/fedimint#7554 enabled the `bindgen` feature for `aws-lc-sys` in fedimint/fedimint@e336a3427f8235d4568a1dca247370a4257a8cb9, so the build [tries to use CMake](https://github.com/aws/aws-lc-rs/blob/aws-lc-sys/v0.30.0/aws-lc-sys/builder/main.rs#L456-L463) but [fails](https://github.com/aws/aws-lc-rs/blob/aws-lc-sys/v0.30.0/aws-lc-sys/builder/cmake_builder.rs#L430-L441). The fix is to just add `cmake` to `nativeBuildInputs`.

On Linux, the build was already broken before this PR because a header file in RocksDB [tries to use `uint64_t`](https://github.com/facebook/rocksdb/blob/v8.10.0/db/blob/blob_file_meta.h#L28) but [doesn't `#include <cstdint>`](https://github.com/facebook/rocksdb/blob/v8.10.0/db/blob/blob_file_meta.h#L8-L14); this can be fixed by adding `-include cstdint` to `CXXFLAGS`. This was Linux-specific because Apple's `<cassert>` header just happens to transitively `#include <stdint.h>`.

In case you do decide to pull the Linux fix into this PR too, note that you'll want to first rebase at least past f1f40778d1efb6149e0bbcc695964c99e0ad4d73 from #488870.

Expand this for an `npb` report showing a concrete patch that fixes the builds.
## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 147bfade6ac3294fb5f2cc74da3af3a5ecd6f299 → 50c265eac92e69c42b3615e98ef4d10de5ed4e84\*

Expand this for a reproducible command.
```sh
npb --base 147bfade6ac3294fb5f2cc74da3af3a5ecd6f299 --head 50c265eac92e69c42b3615e98ef4d10de5ed4e84 --patch /dev/stdin --no-tests -s x86_64-linux -s aarch64-linux -s aarch64-darwin <<'PATCH'
diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
index 05e071b33a6f..ecae131a5de6 100644
--- a/pkgs/by-name/fe/fedimint/package.nix
+++ b/pkgs/by-name/fe/fedimint/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPackages,
+  cmake,
   fetchFromGitHub,
   openssl,
   pkg-config,
@@ -25,11 +26,19 @@ rustPlatform.buildRustPackage rec {
   inherit cargoHash;
 
   nativeBuildInputs = [
+    # 0.10.0 pulls in `aws-lc-sys`, whose build script requires cmake.
+    cmake
     protobuf
     pkg-config
     rustPlatform.bindgenHook
   ];
 
+  # librocksdb-sys 0.16.0+8.10.0 compiles a vendored RocksDB 8.10.0, which is
+  # older than libstdc++'s header cleanup and expects <cstdint> to arrive
+  # transitively. `cc` appends $CXXFLAGS last, so this reaches every C++
+  # translation unit it builds.
+  CXXFLAGS = "-include cstdint";
+
   buildInputs = [
     openssl
   ];
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

❌ → ✅ · 1 package
- `fedimint`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

❌ → ✅ · 1 package
- `fedimint`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `fedimint`
