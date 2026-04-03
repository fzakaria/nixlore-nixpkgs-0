From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c64-debugger: fix the build against `gcc-15`
Date: Fri, 03 Apr 2026 10:26:52 +0000
Message-ID: <506263.patch.565a04569ff7@nixpkgs.nixlore.dev>
In-Reply-To: <506263@nixpkgs.nixlore.dev>
References: <506263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506263/commits/565a04569ff7dfe60af7f68ae7411826c25c13e2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the build fails on `master` as
https://hydra.nixos.org/build/324451165:

```
In file included from Games/c64/Emulators/vice/monitor/asm6502.c:38:
Games/c64/Emulators/vice/monitor/montypes.h:44:13: error: 'bool' cannot be defined via 'typedef'
   44 | typedef int bool;
      |             ^~~~
Games/c64/Emulators/vice/monitor/montypes.h:44:13: note: 'bool' is a keyword with '-std=c23' onwards
```
---
 pkgs/by-name/c6/c64-debugger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/c6/c64-debugger/package.nix b/pkgs/by-name/c6/c64-debugger/package.nix
index 8951b52cbd57..2a1d6e9525bb 100644
--- a/pkgs/by-name/c6/c64-debugger/package.nix
+++ b/pkgs/by-name/c6/c64-debugger/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
 
     # Build C64 debugger
     make -C MTEngine \
-      CFLAGS="-w -O2 -fcommon" \
+      CFLAGS="-w -O2 -fcommon -std=gnu17" \
       CXXFLAGS="-w -O2 --std=c++11" \
       DEFINES="-DRUN_COMMODORE64" \
       -j$NIX_BUILD_CORES
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
 
     # Build 65XE debugger
     make -C MTEngine \
-      CFLAGS="-w -O2 -fcommon" \
+      CFLAGS="-w -O2 -fcommon -std=gnu17" \
       CXXFLAGS="-w -O2 --std=c++11" \
       DEFINES="-DRUN_ATARI" \
       -j$NIX_BUILD_CORES
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
 
     # Build NES debugger
     make -C MTEngine \
-      CFLAGS="-w -O2 -fcommon" \
+      CFLAGS="-w -O2 -fcommon -std=gnu17" \
       CXXFLAGS="-w -O2 --std=c++11" \
       DEFINES="-DRUN_NES" \
       -j$NIX_BUILD_CORES
