From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sdl3-image
Date: Sat, 19 Jul 2025 05:19:37 +0000
Message-ID: <426562.c3091878744@nixpkgs.nixlore.dev>
In-Reply-To: <426562@nixpkgs.nixlore.dev>
References: <426562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426562#issuecomment-3091878744
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem seems to stem from libavif's `libavif-config.cmake`:

this points to libavif.out which doesn't have the includes
```
set(_IMPORT_PREFIX "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0")
```

the `_IMPORT_PREFIX` is then used here
```
# Create imported target avif
add_library(avif SHARED IMPORTED)

set_target_properties(avif PROPERTIES
  INTERFACE_COMPILE_DEFINITIONS "AVIF_DLL"
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
)
```
