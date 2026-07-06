From: "fredclausen" <fredclausen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23, ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-07-06
Date: Mon, 06 Jul 2026 16:15:56 +0000
Message-ID: <539002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002
X-GitHub-Login: fredclausen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `ladybird` to the latest commit (2026-07-06) and `skia` from m144 to
m148, which the new Ladybird revision requires (`skia=148`). `skia`'s only
in-tree consumer is `ladybird`, so the two are bumped together.

### ladybird

The new revision pulls in several upstream changes that needed handling:

- **wuffs 0.3.4**: GIF decoding now `#include`s the single-file
  `wuffs/wuffs-v0.3.c` header (pinned to 0.3.4 via vcpkg). The nixpkgs
  `wuffs` package is 0.4.x (incompatible header name), so the pinned 0.3.4
  header is vendored on the include path, mirroring Ladybird's own vcpkg
  overlay-port (same pattern as `shipwright`'s vendored `stb_image.h`).
- **mimalloc 2.2.7**: `AK/kmalloc.cpp` now calls `mi_heap_get_default()`,
  removed/renamed in mimalloc 3.x (the nixpkgs default). Ladybird pins
  mimalloc 2.2.7, so it's built against the matching 2.x series.
- **Vulkan**: the new CMake requires `VulkanMemoryAllocator` and
  `glslangValidator` when Vulkan is detected; added `vulkan-headers`,
  `vulkan-loader`, `vulkan-memory-allocator`, and `glslang`.
- Dropped the now-obsolete `skpath-enable-edit-methods.patch` (skia m148
  removed the `SK_HIDE_PATH_EDIT_METHODS` guard upstream).

#### Downstream sandbox patches

This revision introduced a new Linux `LibSandbox` (Landlock + seccomp) for
the RequestServer process. Two of its assumptions break on Nix, so two
small patches are carried (kept separate so each can be reverted):

- `allow-readv-writev-in-seccomp-sandbox.patch`: the seccomp policy allows
  `read`/`write` but not `readv`/`writev`. curl/OpenSSL use `readv()` to
  read TLS data, so most HTTPS sites crash RequestServer with `SIGSYS`.
- `allow-nix-cert-store-in-sandbox.patch`: the Landlock policy only allows
  `/etc/ssl`, but on Nix the CA bundle resolves into the store, so TLS
  verification fails with "SSL verification failed". Allows the `cacert`
  store directory (substituted at build time).

Both are unfixed upstream, and Ladybird [no longer accepts external
patches](https://ladybird.org/posts/changing-how-we-develop-ladybird/) as of 2026-06-05, so
they're carried here with FIXME headers to drop once upstream addresses them.

*Disclosure (per [automation/AI policy]): this change was produced with the
assistance of the opencode agent using Claude Opus 4.8. All diagnosis
(strace of the sandbox crashes, root-causing the readv/writev and CA-store
issues), the patches, and this summary were reviewed and verified by me
before submission. AI use in the commits is disclosed via `Assisted-by:`
trailers.*

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539002
base-commit: 11ff1f17b3022e6004cf52ea14fc0cd87cad6314
