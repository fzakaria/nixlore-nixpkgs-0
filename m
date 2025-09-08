From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 22.0.0-unstable-2025-08-31 -> 22.0.0-unstable-2025-09-07
Date: Mon, 08 Sep 2025 05:07:20 +0000
Message-ID: <441048.c3264621565@nixpkgs.nixlore.dev>
In-Reply-To: <441048@nixpkgs.nixlore.dev>
References: <441048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441048#issuecomment-3264621565
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm-stress works on my emulated IBM System/390 (`pkgsCross.s390x.llvmPackages_git.llvm`):
```
; ModuleID = '/tmp/autogen.bc'
source_filename = "/tmp/autogen.bc"

define void @autogen_SD0(ptr %0, ptr %1, ptr %2, i32 %3, i64 %4, i8 %5) {
BB:
  %A4 = alloca <4 x i16>, align 8
  %A3 = alloca <4 x i64>, align 32
...
```
Though there _is_ an error compiling compiler-rt for the System/390 (that can probably be fixed in another PR...):
```
/build/compiler-rt-src-22.0.0-unstable-2025-09-07/compiler-rt/lib/xray/xray_tsc.h: Assembler messages:
/build/compiler-rt-src-22.0.0-unstable-2025-09-07/compiler-rt/lib/xray/xray_tsc.h:104: Error: Unrecognized opcode: `stckf'
/build/compiler-rt-src-22.0.0-unstable-2025-09-07/compiler-rt/lib/xray/xray_tsc.h:104: Error: Unrecognized opcode: `stckf'
```
So I tried on another extremely widely used platform, aarch32 (`pkgsCross.armv7l-hf-multiplatform.llvmPackages_git.clang`) and it looks good:
```
./result/bin/clang --version
clang version 22.0.0git
Target: armv7l-unknown-linux-gnueabihf
Thread model: posix
InstalledDir: /nix/store/jkgymv0bm9ib6ax4h3v4jq5sczph7ach-clang-armv7l-unknown-linux-gnueabihf-22.0.0-unstable-2025-09-07/bin
```
Nit: I tried to test it on target using my [Nixplay photo frame](https://github.com/nixvegas/nixpwned), and got an [image built](https://github.com/NixVegas/nixpwned/commit/d2a026531eec42b8772770a1c701c951dc3d8e28), but the voltage regulator just fried for some reason and Tristan has my only other one right now.

![vreg](https://github.com/user-attachments/assets/a276ce89-8b08-4a67-a6af-4fe103719e28)
