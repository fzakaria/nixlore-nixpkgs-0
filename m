From: "glados-creator" <glados-creator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple issues in Ceph<20.2.4
Date: Thu, 01 Oct 2026 11:39:14 +0000
Message-ID: <560235.c5930539015@nixpkgs.nixlore.dev>
In-Reply-To: <560235@nixpkgs.nixlore.dev>
References: <560235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560235#issuecomment-5930539015
X-GitHub-Login: glados-creator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guy isn't there an issue with the gcc16
```bash
nix log /nix/store/2njbd5rfl86a9iyw2r0b569rgvvnbyzm-ceph-20.2.4.drv | tail
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF ... DCMAKE_INSTALL_LOCALEDIR=/nix/store/r58jfv3nmpiz0122f9y0b8y808y9la8s-ce>
-- The CXX compiler identification is GNU 16.2.0
-- The C compiler identification is GNU 16.2.0
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/gcc
.......
[  5%] Built target common_texttable_obj
[  5%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/mds-client_options.cc.o
[  5%] Building CXX object src/crypto/openssl/CMakeFiles/ceph_crypto_openssl.dir/openssl_crypto_plugin.cc.o
In file included from /build/ceph-20.2.4.tar.gz-patched/src/cls/lock/cls_lock_types.cc:15:
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:209:55: error: 'uint64_t' has not been declared
  209 |     virtual void dump_unsigned(std::string_view name, uint64_t u) = 0;
      |                                                       ^~~~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:17:1: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   16 | #include <map>
  +++ |+#include <cstdint>
   17 | #include <vector>
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:310:47: error: 'uint64_t' has not been declared
  310 |     void dump_unsigned(std::string_view name, uint64_t u) override;
      |                                               ^~~~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:310:47: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:428:47: error: 'uint64_t' has not been declared
  428 |     void dump_unsigned(std::string_view name, uint64_t u) override;
      |                                               ^~~~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:428:47: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:485:47: error: 'uint64_t' has not been declared
  485 |     void dump_unsigned(std::string_view name, uint64_t u) override;
      |                                               ^~~~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:485:47: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:517:33: error: 'uint64_t' was not declared in this scope
  517 |   std::string fixed_u_to_string(uint64_t num, int scale);
      |                                 ^~~~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:517:33: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:517:47: error: expected primary-expression before 'int'
  517 |   std::string fixed_u_to_string(uint64_t num, int scale);
      |                                               ^~~
[  5%] Building C object src/erasure-code/jerasure/CMakeFiles/gf-complete_objs.dir/gf-complete/src/gf_w64.c.o
[  5%] generating /build/ceph-20.2.4.tar.gz-patched/build/include/tracing/pg.h
[  5%] Building CXX object src/common/options/CMakeFiles/common-options-objs.dir/mon_options.cc.o
[  6%] Linking CXX static library ../../../lib/libdmclock.a
[  6%] Built target pg-tp
....
[  9%] Built target qatlib_ext
make: *** [Makefile:146: all] Error 2
```
chatgpt tells me that it has been fixed on the ceph repo or something , idk if it's a ceph issue or nix-ceph pkgs or gcc or nix-gcc 16 issue , an i even not the only one having this issue

some more infos
```bash
root@astra /e/nixos (main)# cat flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";

    home-manager.url = "github:nix-community/home-manager";
    disko.url = "github:nix-community/disko";
    # fenix.url = "github:nix-community/fenix/monthly";
    # vulnix.url = "github:nix-community/vulnix";
    nixpkgs-xr.url = "github:nix-community/nixpkgs-xr";
    # NUR.url = "github:nix-community/NUR";
    # nix-mineral.url = "github:nix-community/nix-mineral";
    # stylix.url = "github:nix-community/stylix";
    lanzaboote.url = "github:nix-community/lanzaboote";
    nix-ld.url = "github:Mic92/nix-ld";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
root@astra /e/nixos (main)# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260825.08eff66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos-unstable"`
 - nixpkgs: `/nix/store/nvxhkk3gxcd12sqf1a073gnxknlf6g1b-source`
github : https://github.com/glados-creator/nixos
```
