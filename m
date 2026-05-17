From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x265: 4.1 -> 4.2
Date: Sun, 17 May 2026 08:16:34 +0000
Message-ID: <520247.c4469872368@nixpkgs.nixlore.dev>
In-Reply-To: <520247@nixpkgs.nixlore.dev>
References: <520247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520247#issuecomment-4469872368
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 757acf21b82a3ca9a070e0267acc10faced77bb3 `x265: 4.1 -> 4.2` broke the build of `pkgsi686Linux.x265` on `staging` as:

```
$ nix build --no-link -f. pkgsi686Linux.x265 -L
...
x265> [ 17%] Building ASM_NASM object common/CMakeFiles/common.dir/x86/cpu-a.asm.o
x265> /build/x265_4.2/source/common/x86/cpu-a.asm:181: error: ELF format cannot produce non-PC-relative PLT references
x265> /build/x265_4.2/source/common/../common/x86/x86inc.asm:1128: ... from macro `call' defined here
x265> make[2]: *** [common/CMakeFiles/common.dir/build.make:88: common/CMakeFiles/common.dir/x86/cpu-a.asm.o] Error 1
x265> make[2]: *** Waiting for unfinished jobs....
```
