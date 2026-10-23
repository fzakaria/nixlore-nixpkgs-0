From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixl: fix build
Date: Fri, 23 Oct 2026 11:59:50 +0000
Message-ID: <577817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577817
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
```
[49/158] Compiling C++ object src/utils/libfabric/libnixl_libfabric_utils.a.p/libfabric_rail.cpp.o
In file included from ../src/utils/libfabric/libfabric_common.h:31,
                 from ../src/utils/libfabric/libfabric_rail.h:33,
                 from ../src/utils/libfabric/libfabric_rail.cpp:19:
In function 'int fi_mr_reg(fid_domain*, const void*, size_t, uint64_t, uint64_t, uint64_t, uint64_t, fid_mr**, void*)',
    inlined from 'nixl_status_t ControlRequestPool::createBufferChunk(size_t, BufferChunk&)' at ../src/utils/libfabric/libfabric_rail.cpp:221:18:
/nix/store/2xqq3anf6n6vbim6k5hcarisa1h135mh-libfabric-2.6.0-dev/include/rdma/fi_domain.h:417:31: warning: '<unknown>' may be used uninitialized [-Wmaybe-uninitialized]
  417 |         return domain->mr->reg(&domain->fid, buf, len, acs, offset,
      |                ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  418 |                                requested_key, flags, mr, context);
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/2xqq3anf6n6vbim6k5hcarisa1h135mh-libfabric-2.6.0-dev/include/rdma/fi_domain.h:417:31: note: by argument 2 of type 'const void*' to 'int(fid*, const void*, size_t, uint64_t, uint64_t, uint64_t, uint64_t, fid_mr**, void*)' {aka 'int(fid*, const void*, long unsigned int, long unsigned int, long unsigned int, long unsigned int, long unsigned int, fid_mr**, void*)'}
[50/158] Compiling C++ object src/core/libnixl.so.p/nixl_md_manager.cpp.o
```
cc @nixos/cuda-maintainers

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577817
base-commit: 723ba0e93803019c09bf913c482445d6482bb77e
