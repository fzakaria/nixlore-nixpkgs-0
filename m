From: "edilmedeiros" <edilmedeiros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libjson-rpc-cpp: add support for darwin
Date: Thu, 04 Jun 2026 19:24:06 +0000
Message-ID: <528089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528089
X-GitHub-Login: edilmedeiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update package `libjson-rpc-cpp` to build on darwin systems.

This patch removes linux-specific `patchelf` fixes.

It also adds the `-DWITH_COVERAGE=OFF` build flag.
This is not strictly required, but a nice to have for consumers to emit less noise when using the library.

This builds correctly on `aarch64-darwin` and was used to build [bitcoin-api-cpp](https://github.com/hkalodner/bitcoin-api-cpp/tree/952bef34a7ad63f752982afcc6231013db7a19dd) which is a dependency of [Blocksci](https://github.com/ClubeBitcoinUnB/BlockSci).
The tool can correctly access the `bitcoind` rpc, which gives me strong confidence this build is working well.

Basic checks

❯ nix build .#libjson-rpc-cpp -L
❯ ./result/bin/jsonrpcstub --help
Usage: ./result/bin/jsonrpcstub  [-hv] [<specfile>] [--version] [--cpp-server=<namespace::classname>] [--cpp-server-file=<filename.h>] [--cpp-client=<namespace::classname>] [--cpp-client-file=<filename.h>] [--js-client=<classname>] [--js-client-file=<filename.js>] [--py-client=<classname>] [--py-client-file=<filename.py>]

  <specfile>                path of input specification file
  -h, --help                print this help and exit
      --version             print version and exit
  -v, --verbose             print more information about what is happening
      --cpp-server=<namespace::classname>
                            name of the C++ server stub class
      --cpp-server-file=<filename.h>
                            name of the C++ server stub file
      --cpp-client=<namespace::classname>
                            name of the C++ client stub class
      --cpp-client-file=<filename.h>
                            name of the C++ client stub file
      --js-client=<classname>
                            name of the JavaScript client stub class
      --js-client-file=<filename.js>
                            name of the JavaScript client stub file
      --py-client=<classname>
                            name of the Python client stub class
      --py-client-file=<filename.py>
                            name of the Python client stub file

❯ ./result/bin/jsonrpcstub --version
jsonrpcstub version 1.4.1
❯ otool -L ./result/bin/jsonrpcstub
./result/bin/jsonrpcstub:
        /nix/store/kbnjamqwml6jrfxjpykqra8s93asmggy-libjson-rpc-cpp-1.4.1/lib/libjsonrpccpp-stub.1.dylib (compatibility version 1.0.0, current version 1.4.1)
        /nix/store/kbnjamqwml6jrfxjpykqra8s93asmggy-libjson-rpc-cpp-1.4.1/lib/libjsonrpccpp-common.1.dylib (compatibility version 1.0.0, current version 1.4.1)
        /nix/store/yv01s1m6dd69ggzs76ngdzm1sfrcbasj-jsoncpp-1.9.7/lib/libjsoncpp.27.dylib (compatibility version 27.0.0, current version 1.9.7)
        /nix/store/gi13rajhlvhnc0zgsff0dzidfgg3pkyl-argtable-3.3.1/lib/libargtable3.0.dylib (compatibility version 0.0.0, current version 0.0.0)
        /usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 2100.43.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
❯ PKG_CONFIG_PATH="$PWD/result/lib/pkgconfig" \
    nix shell .#pkg-config --command pkg-config --cflags --libs libjsonrpccpp-stub
-I/nix/store/kbnjamqwml6jrfxjpykqra8s93asmggy-libjson-rpc-cpp-1.4.1/include -L/nix/store/kbnjamqwml6jrfxjpykqra8s93asmggy-libjson-rpc-cpp-1.4.1/lib -ljsoncpp -ljsonrpccpp-common

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/528089
base-commit: 7b55e7a0735f27b48c57c692c24edd7f99be107c
