From: "iainlane" <iainlane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/virtualisation: support EROFS store image compression
Date: Thu, 05 Nov 2026 23:45:57 +0000
Message-ID: <583821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583821
X-GitHub-Login: iainlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QEMU and VZ currently create uncompressed EROFS images for the guest's Nix store. Callers cannot trade image creation time for a smaller image.

Here we add `virtualisation.nixStoreImageCompression` to both backends. The default is `null`, which preserves uncompressed images, as today. The option supports strings such as `"lz4"` to use the compressor's defaults, or a tagged attribute set which can configure an algorithm with options:
```nix
virtualisation.nixStoreImageCompression= {
  zstd = {
    level = 6;
    dictionarySize = 65536;
  };
};
```
The option supports `lz4`, `lz4hc`, `lzma`, `deflate`, `libdeflate` and `zstd`. Each algorithm exposes its supported settings with bounds checks. The module system converts string values to the corresponding attribute set, which lets defaults and settings be merged.

The launcher checks that the selected decoder is enabled in the guest's kernel configuration before creating the image. LZMA requires a kernel with `CONFIG_EROFS_FS_ZIP_LZMA=y`. The default nixpkgs kernel does not enable that decoder. The LZMA boot test enables it through `boot.kernelPatches`.

Compression settings do not change the guest derivation. This matters for VZ builder bootstrapping, because changing image compression must not require rebuilding the Linux guest.

For compressed images, VZ includes the evaluated compression settings in its image cache key. Changing compression therefore creates a new image even when the guest closure is unchanged. With compression disabled, VZ retains the original closure-based filename so existing cached images can be reused. QEMU creates its image on each launch.

Add a manual example, option documentation and a 26.11 release note.

## Validation

- Evaluation and image round-trip tests cover all six algorithms, both configuration forms, setting validation and the generated mkfs arguments. These passed on aarch64-darwin and x86_64-linux.
- The QEMU test covers all six compressors with sequential VM boots. It inspects a known compressible payload with `dump.erofs` and verifies that its on-disk size is smaller than its logical size. It also checks that each store is readable, that a writable overlay on the Zstandard image can build a derivation, and that the other five read-only stores reject that build. All six passed on x86_64-linux nixbuild. Turning compression off makes the inode-size check fail. The existing `qemu-vm-store` test also passed.
- Kernel-support regressions exercise accepted configurations and reject missing or disabled decoders for every algorithm. Weakening the guard to accept any mention of the option makes the disabled-decoder test fail. The actual default kernel is also rejected for LZMA with the explicit decoder requirement.
- VZ evaluation tests check the generated launcher and cache invalidation for changes to the closure, algorithm, level and dictionary size. Regressions check that compression preserves the guest derivation and that uncompressed images retain their original cache filenames.
- Manual VZ boots passed on an Apple silicon Mac running macOS 27.0.1, using vzvm 1.1.0 and an aarch64-linux guest with the standard Linux 6.18.60 kernel. A Zstandard image (level 6, 64 KiB dictionary) booted twice; the second launch reused the image with its inode and modification time unchanged. Switching to LZ4 created a new image, removed the previous cached image and booted the same guest derivation. Each boot checked the EROFS mount and store registration, built a small derivation through the writable overlay and powered off successfully. These tests used a tmpfs overlay with Rosetta disabled. The other four algorithms have QEMU boot coverage, but were not booted under VZ.
- The full NixOS manual builds, including the option reference, and the manual example evaluates. nixfmt and the Nix analyser pass with the repository's CI configuration.

- `nixpkgs-vet` 0.3.5 and the additional CI checks pass against the merge with `master` at `329f90a85c70`. The documented wrapper encountered a local `/var/empty/.cache/nix` error on macOS; its unchanged verifier and both additional checks passed with isolated Nix configuration.

To run the automated tests on Linux from this checkout:
```console
nix-build -A nixosTests.erofs-store-image -A nixosTests.vz-vm-eval \
  -A nixosTests.qemu-vm-store -A nixosTests.qemu-vm-store-compression
```
## Image creation comparison on nixbuild.net

Measured the helper's actual tar-to-mkfs pipeline using the `qemu-vm-store.nodes.imageWritable` NixOS guest closure, including store registration: 571 store paths, totalling 1,084.7 MiB of NAR data. Boot validation uses separate guest closures, including the decoder-enabled LZMA test kernel.

Ran the benchmark as an x86_64-linux derivation on a nixbuild.net builder. The sandbox had two CPUs on an AMD Ryzen 7 7700 host and a 7 GB memory allocation. It reported Linux 6.12.85. The erofs-utils version was 1.9.4, with its default two workers and 4 KiB block size. All cases used the same closure and helper arguments apart from compression.

| Compression | Image size | Size relative to uncompressed | Creation time, median (range) |
| --- | ---: | ---: | ---: |
| Disabled | 1,080.2 MiB | 100.0% (1.00:1) | 3.10 s (2.79–4.52 s) |
| LZ4 defaults | 705.8 MiB | 65.3% (1.53:1) | 3.95 s (3.92–3.95 s) |
| LZ4HC, default level 9 | 660.4 MiB | 61.1% (1.64:1) | 19.68 s (19.59–20.82 s) |
| MicroLZMA, default preset 6 | 526.5 MiB | 48.7% (2.05:1) | 91.17 s (90.63–91.67 s) |
| DEFLATE, default level 1 | 607.1 MiB | 56.2% (1.78:1) | 14.74 s (14.69–14.94 s) |
| libdeflate, default level 1 | 580.5 MiB | 53.7% (1.86:1) | 11.67 s (11.57–12.23 s) |
| Zstandard, level 6, 64 KiB dictionary | 559.5 MiB | 51.8% (1.93:1) | 54.59 s (54.42–54.61 s) |

There were three runs per setting, after one uncompressed warm-up, with rotated case order and normal buffered I/O. Image sizes were identical across repeats. The first image for each setting passed `fsck.erofs` verification with data decoding enabled. Images were removed after each run.

Times exclude downloads, Nix evaluation, decoder preflight, verification and VM boot. There was no cache purge or fsync. [Nixbuild includes build storage in its memory allocation][nixbuild-resources], so these timings represent that sandbox's I/O performance. These measurements show the size and creation-time trade-off for one closure; they do not measure guest boot time or workload performance.

[nixbuild-resources]: https://docs.nixbuild.net/resource-selection/

Compression reduced image size by 34.7% with LZ4 and 51.3% with MicroLZMA. The additional creation time applies on each QEMU launch, while VZ reuses an image until its closure or compression settings change.

## Automation disclosure

The implementation, tests, benchmarks, private review and this PR description were assisted by OpenAI Codex (GPT-6).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583821
base-commit: 2cfda0dd7f6a3838bddfe1681876c18cb77dfded
