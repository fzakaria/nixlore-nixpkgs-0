From: "ferguscollins" <ferguscollins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro: add melonDS DS core
Date: Mon, 18 May 2026 15:07:55 +0000
Message-ID: <521417.c4479000858@nixpkgs.nixlore.dev>
In-Reply-To: <521417@nixpkgs.nixlore.dev>
References: <521417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521417#issuecomment-4479000858
X-GitHub-Login: ferguscollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting the status I was seeing before I closed this. No need to continue here if the other PR is ready.

---

Currently there seem to be three predominant issues:

1. `zlib` is trying to rename its own files causing the following error:

```sh
-- Renaming
--     /nix/store/lw5yk36dsq4jas3h9jf74b0x2zh4c0k5-source/zconf.h
-- to 'zconf.h.included' because this file is included with zlib
-- but CMake generates it automatically in the build directory.
CMake Error at /nix/store/lw5yk36dsq4jas3h9jf74b0x2zh4c0k5-source/CMakeLists.txt:76 (file):
  file RENAME failed to rename

    /nix/store/lw5yk36dsq4jas3h9jf74b0x2zh4c0k5-source/zconf.h

  to

    /nix/store/lw5yk36dsq4jas3h9jf74b0x2zh4c0k5-source/zconf.h.included

  because: Permission denied
```

2. `example` and `example64` are built but the fetch is not defined in advance, so I don't know where I can provide it a cache. I don't even know what they are.

```sh
CMake Error at /nix/store/zipr7a2ii2diinl3vs1xw43bi53062cr-source/cmake/FetchDependencies.cmake:82 (set_target_properties):
  set_target_properties Can not find target to add properties to: example
Call Stack (most recent call first):
  /nix/store/zipr7a2ii2diinl3vs1xw43bi53062cr-source/CMakeLists.txt:88 (include)


CMake Error at /nix/store/zipr7a2ii2diinl3vs1xw43bi53062cr-source/cmake/FetchDependencies.cmake:84 (set_target_properties):
  set_target_properties Can not find target to add properties to: example64
Call Stack (most recent call first):
/nix/store/zipr7a2ii2diinl3vs1xw43bi53062cr-source/CMakeLists.txt:88 (include)
```

3. One of several of the fetches are possibly failing silently causing core to not be built. I suspect that the hyphenated dependencies are the issue as I cannot get them to reference the local cache, resulting in the following behaviour:

  a. The fetches claim that they will fetch from the remote instead of using the local cache, but do not fail for being in sandbox mode before the other failures occur.

```sh
-- Using melonDS: /nix/store/zipr7a2ii2diinl3vs1xw43bi53062cr-source (local)
-- Using libretro-common: https://github.com/JesseTG/libretro-common (ref 8e2b884)
-- Using embed-binaries: https://github.com/andoalon/embed-binaries (ref 078b62b)
-- Using glm: /nix/store/s6q0bfq9yankx21qg5rxg7p1a3hkjnws-source (local)
-- Using libslirp: /nix/store/cpygv15l85rmqw15w2gw4x3jc0chvvcd-source (local)
-- Using pntr: /nix/store/xxps17kax719khcq3267lgbhqq9gsdlr-source (local)
-- Using fmt: /nix/store/nr82wflgrdisjc66djlsvbs5vsjdzb5q-source (local)
-- Using yamc: /nix/store/gjwrj7dr3my8dj89hrf3ccc97w3ikccy-source (local)
-- Using span-lite: https://github.com/martinmoene/span-lite (ref 00afc28)
-- Using date: /nix/store/l3zdmr181j1jv0xn37rp0whdag287h3p-source (local)
-- Using zlib: /nix/store/lw5yk36dsq4jas3h9jf74b0x2zh4c0k5-source (local)
```

  b. `core` is then not present further on

```sh
CMake Error at /nix/store/zipr7a2ii2diinl3vs1xw43bi53062cr-source/cmake/ConfigureFeatures.cmake:252 (target_compile_definitions):
  Cannot specify compile definitions for target "core" which is not built by
  this project.
Call Stack (most recent call first):
  /nix/store/zipr7a2ii2diinl3vs1xw43bi53062cr-source/cmake/ConfigureDependencies.cmake:36 (add_common_definitions)
  /nix/store/zipr7a2ii2diinl3vs1xw43bi53062cr-source/CMakeLists.txt:90 (include)
```

  c. `embed-binaries` is thrown under the bus first

```sh
-- melonDS DS version string: '1.2.0'
CMake Error at /nix/store/zipr7a2ii2diinl3vs1xw43bi53062cr-source/src/libretro/CMakeLists.txt:4 (include):
  include could not find requested file:

    embed-binaries


CMake Error at /nix/store/zipr7a2ii2diinl3vs1xw43bi53062cr-source/src/libretro/CMakeLists.txt:134 (embed_binaries):
  Unknown CMake command "embed_binaries".
```

I suspect that these three issues are actually separate and will not fix each other.
