From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmpdclient: 2.22 -> 2.23; enable tests
Date: Sat, 26 Jul 2025 19:13:30 +0000
Message-ID: <427605.c3122576167@nixpkgs.nixlore.dev>
In-Reply-To: <427605@nixpkgs.nixlore.dev>
References: <427605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427605#issuecomment-3122576167
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke cross compilation
```
% nix-build . -A pkgsCross.riscv64.libmpdclient
<..............>
Compiler for C supports arguments -Wunreachable-code-aggressive: NO
Compiler for C supports link arguments -Wl,--version-script=/build/source/test.ld: YES
Configuring version.h using configuration
Found pkg-config: NO
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency check found: NO

meson.build:202:14: ERROR: Dependency lookup for check with method 'pkgconfig' failed: Pkg-config for machine host machine not found. Giving up.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
