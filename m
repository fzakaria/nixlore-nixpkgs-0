From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: fix riscv64-linux build
Date: Sun, 21 Jun 2026 07:32:27 +0000
Message-ID: <533657.c4761260764@nixpkgs.nixlore.dev>
In-Reply-To: <533657@nixpkgs.nixlore.dev>
References: <533657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533657#issuecomment-4761260764
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nodejs-slim failed:
> 
> ```
> [1898/1961] LINK mksnapshot
> /nix/store/nihfssddzqkyi112la150yybgkslvr8x-riscv64-unknown-linux-gnu-binutils-2.46/bin/riscv64-unknown-linux-gnu-ld.bfd: warning: libsimdutf.so.34, needed by /nix/store/jv2ybfpdi80ghqj9chbvkmwkb3qb9rjd-ada-riscv64-unknown-linux-gnu-3.4.4/lib/libada.so, may conflict with libsimdutf.so.20
> [1899/1961] STAMP obj/tools/v8_gypfiles/v8_snapshot.actions_depends.stamp
> [1900/1961] ACTION generating: "obj/tools/v8_gypfiles/v8_snapshot.gen/snapshot.cc" "obj/tools/v8_gypfiles/v8_snapshot.gen/embedded.S"
> FAILED: [code=261] obj/tools/v8_gypfiles/v8_snapshot.gen/snapshot.cc obj/tools/v8_gypfiles/v8_snapshot.gen/embedded.S
> cd ../../tools/v8_gypfiles; /nix/store/yskx7jd6nj30pnzp6wkb1fp6vzm0s1r3-qemu-user-11.0.1/bin/qemu-riscv64 /build/node-v24.15.0/out/Release/mksnapshot --turbo_instruction_scheduling --stress-turbo-late-spilling "--target_os=linux" "--target_arch=riscv64" --startup_src /build/node-v24.15.0/out/Release/obj/tools/v8_gypfiles/v8_snapshot.gen/snapshot.cc --embedded_variant Default --embedded_src /build/node-v24.15.0/out/Release/obj/tools/v8_gypfiles/v8_snapshot.gen/embedded.S --concurrent-builtin-generation "--concurrent-turbofan-max-threads=0" --no-native-code-counters
> 
> 
> #
> # Fatal error in , line 0
> # Check failed: 0 == ret.
> #
> #
> #
> #FailureMessage Object: 0xffffea38f9e8
> ==== C stack trace ===============================
> 
>     /build/node-v24.15.0/out/Release/mksnapshot(v8::base::debug::StackTrace::StackTrace()+0x18) [0x55555766641a]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0xb41a44) [0x555556091a44]
>     /build/node-v24.15.0/out/Release/mksnapshot(V8_Fatal(char const*, ...)+0x114) [0x5555560845ae]
>     /build/node-v24.15.0/out/Release/mksnapshot(v8::base::OS::SetPermissions(void*, unsigned long, v8::base::OS::MemoryPermission)+0) [0x55555608d338]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x3ac806) [0x5555558fc806]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x3ae92a) [0x5555558fe92a]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x3b0778) [0x555555900778]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x306a48) [0x555555856a48]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x308d90) [0x555555858d90]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x307196) [0x555555857196]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x3189a2) [0x5555558689a2]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x33af9c) [0x55555588af9c]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x33b16a) [0x55555588b16a]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x33b4d2) [0x55555588b4d2]
>     /build/node-v24.15.0/out/Release/mksnapshot(v8::platform::DefaultJobState::Join()+0x1f2) [0x555556099b92]
>     /build/node-v24.15.0/out/Release/mksnapshot(v8::platform::DefaultJobHandle::Join()+0x12) [0x555556099d6a]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x338a5e) [0x555555888a5e]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x34b444) [0x55555589b444]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x34bcc8) [0x55555589bcc8]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x2f8d3e) [0x555555848d3e]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x2f94e2) [0x5555558494e2]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x2f9e5e) [0x555555849e5e]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x2fd3ac) [0x55555584d3ac]
>     /build/node-v24.15.0/out/Release/mksnapshot(+0x92f0bc) [0x555555e7f0bc]
> ninja: build stopped: subcommand failed.
> make: *** [Makefile:159: node] Error 5
> ```
> 
> It seems like it wants to use QEMU for usermode emulation despite being a cross build. The usermode emulation doesn't work for me at least because my builder is using a 64k page size and RISC-V does not support that.

Hi,

Have fix nodejs in other PR.

Best Regards
