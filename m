From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: imhex
Date: Tue, 07 Oct 2025 10:01:49 +0000
Message-ID: <449445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449445
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Build the package with latest nixpkgs

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309019652

### Relevant log output
```console
Log unavailable on Hydra.
Local build shows:

error: Cannot build '/nix/store/84ikw0ikc8hq1mqdad0hgsz58kx7nla7-imhex-1.37.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/z2syramg1xn1xy5l27dwdvc8sbzk9d3k-imhex-1.37.4
       Last 25 log lines:
       > -- Performing Test COMPILER_HAS_DEPRECATED_ATTR
       > -- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
       > -- Found Fontconfig: /nix/store/ga9ismvvkc7vhz4dnk51ws2472di7708-fontconfig-2.17.1-lib/lib/libfontconfig.so (found version "2.17.1")
       > -- Using Fontconfig version: 2.17.1
       > -- Enabling decompression support using ZLIB (1.3.1)
       > -- Found BZip2: /nix/store/j59qq0cqb364kzzrx2r32swfljwklxlq-bzip2-1.0.8/lib/libbz2.so (found version "1.0.8")
       > -- Looking for BZ2_bzCompressInit
       > -- Looking for BZ2_bzCompressInit - found
       > -- Enabling decompression support using BZip2 ()
       > -- Could NOT find LibLZMA (missing: LIBLZMA_LIBRARY LIBLZMA_INCLUDE_DIR)
       > -- Found ZSTD: /nix/store/34g76lg3qsd6r9mh2450igcx151ig9h4-zstd-1.5.7/lib/libzstd.so
       > -- Found Zstd: /nix/store/34g76lg3qsd6r9mh2450igcx151ig9h4-zstd-1.5.7/lib/libzstd.so
       > -- Enabling decompression support using ZSTD ()
       > -- Could NOT find LZ4 (missing: LZ4_LIBRARY LZ4_INCLUDE_DIR)
       > CMake Error at lib/third_party/edlib/CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       >
```
### Additional context

I think it's because of https://github.com/WerWolv/ImHex/blob/a76eae2c11d2249a7ab6c938cab0dcd8fc750b22/CMakeLists.txt#L1

`cmake_minimum_required(VERSION 3.25)` inside ImHex; but nixpkgs updated CMake; causing for a build time assert to fail.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@kashw2 @cafkafk @GovanifY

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449445
