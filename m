From: "MicroTransactionsMatterToo" <MicroTransactionsMatterToo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet-sdk_11: dotnet 11 breaks all debuggers (to varying degrees) due to faulty patching of symbols from `libunwind` in `libmscordaccore.so`
Date: Wed, 16 Sep 2026 07:50:30 +0000
Message-ID: <563805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563805
X-GitHub-Login: MicroTransactionsMatterToo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Pretty much as described, trying to debug any dotnet executable when running dotnet 11 fails due to "missing symbol `_Ux86_64_step`" in `libmscordaccore.so`. This is baffling, because Microsoft stopped dynamically linking `libunwind`, which is where this symbol comes from, in dotnet 9.

 The source files for dotnet are Microsoft's own builds, and checking those files (the unpatched ones), for both 10 and 11, the relevant bit of code (it is only called in `DAC_PAL_VirtualUnwindOutOfProc`) shows it's present, albeit not named. You can see this in Binary Ninja or any other disassembler

Checking the same `.so` for 10 shows no change, although the name has been added, but for 11, the relevant function has been renamed, but completely stubbed out, replaced with an extern to nowhere, since `libunwind` is not a dynamic dependency of the `.so`.

I don't know enough about how NixOS patches binaries to fix it, but someone should look into this.

### Steps to reproduce

1. Install dotnet-sdk_11
2. Create a basic C# project
3. Attempt to debug it
4. It will fail with various error messages such as `CLR load callback is already in error state. A debug component is not installed. (0x80131C3C). The error code is CORDBG_E_DEBUG_COMPONENT_MISSING, or 0x80131C3C.`

Note: The above error message is largely irrelevant, the actual error is caused by a failure to load `libmscordaccore.so`, which is only pulled in when debugging. The message also differs depending on which IDE or tool you're using to debug with.

### Expected behaviour

Debugging functions

### Screenshots

_No response_

### Relevant log output

```console
LD_DEBUG=libs output from an attempted debugging Rider. I have confirmed debugging doesn't work in other IDE's, this isn't a Rider issue

   4096894:	find library=libpthread.so.0 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/glibc-hwcaps/x86-64-v3:/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/glibc-hwcaps/x86-64-v2:/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/glibc-hwcaps/x86-64-v3:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/glibc-hwcaps/x86-64-v2:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/glibc-hwcaps/x86-64-v3:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/glibc-hwcaps/x86-64-v2:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libpthread.so.0
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libpthread.so.0
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libpthread.so.0
   4096894:	 search path=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/glibc-hwcaps/x86-64-v3:/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/glibc-hwcaps/x86-64-v2:/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib:/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3:/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2:/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib		(RUNPATH from file /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker)
   4096894:	  trying file=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0
   4096894:	  trying file=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0
   4096894:	  trying file=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libpthread.so.0
   4096894:	  trying file=/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0
   4096894:	  trying file=/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0
   4096894:	  trying file=/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib/libpthread.so.0
   4096894:	 search cache=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/etc/ld.so.cache
   4096894:	 search path=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/glibc-hwcaps/x86-64-v3:/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/glibc-hwcaps/x86-64-v2:/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib		(system search path)
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libpthread.so.0
   4096894:	
   4096894:	find library=libdl.so.2 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libdl.so.2
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libdl.so.2
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libdl.so.2
   4096894:	 search path=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib:/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib		(RUNPATH from file /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker)
   4096894:	  trying file=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libdl.so.2
   4096894:	  trying file=/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib/libdl.so.2
   4096894:	 search cache=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/etc/ld.so.cache
   4096894:	 search path=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib		(system search path)
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libdl.so.2
   4096894:	
   4096894:	find library=libstdc++.so.6 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libstdc++.so.6
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libstdc++.so.6
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libstdc++.so.6
   4096894:	 search path=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib:/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib		(RUNPATH from file /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker)
   4096894:	  trying file=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libstdc++.so.6
   4096894:	
   4096894:	find library=libm.so.6 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libm.so.6
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libm.so.6
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libm.so.6
   4096894:	 search path=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib:/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib		(RUNPATH from file /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker)
   4096894:	  trying file=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libm.so.6
   4096894:	  trying file=/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib/libm.so.6
   4096894:	 search cache=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/etc/ld.so.cache
   4096894:	 search path=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib		(system search path)
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libm.so.6
   4096894:	
   4096894:	find library=libgcc_s.so.1 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libgcc_s.so.1
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libgcc_s.so.1
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libgcc_s.so.1
   4096894:	 search path=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib:/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib		(RUNPATH from file /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker)
   4096894:	  trying file=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libgcc_s.so.1
   4096894:	
   4096894:	find library=libc.so.6 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libc.so.6
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libc.so.6
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libc.so.6
   4096894:	 search path=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib:/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib		(RUNPATH from file /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker)
   4096894:	  trying file=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libc.so.6
   4096894:	  trying file=/nix/store/pvc1kn4r39y8jk0wskzl8rb4m6jmy4fp-gcc-15.2.0-libgcc/lib/libc.so.6
   4096894:	 search cache=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/etc/ld.so.cache
   4096894:	 search path=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib		(system search path)
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so.6
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/ld-linux-x86-64.so.2
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so.6
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libgcc_s.so.1
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libm.so.6
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libstdc++.so.6
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libdl.so.2
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libpthread.so.0
   4096894:	
   4096894:	
   4096894:	initialize program: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker
   4096894:	
   4096894:	
   4096894:	transferring control: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/dotnet/host/fxr/10.0.10/libhostfxr.so
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/dotnet/shared/Microsoft.NETCore.App/10.0.10/libhostpolicy.so
   4096894:	
   4096894:	find library=librt.so.1 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/librt.so.1
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/librt.so.1
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/librt.so.1
   4096894:	 search path=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib		(system search path)
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/librt.so.1
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/librt.so.1
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libcoreclr.so
   4096894:	
   4096894:	find library=liblttng-ust.so.0 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/liblttng-ust.so.0
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/liblttng-ust.so.0
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/liblttng-ust.so.0
   4096894:	 search path=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/glibc-hwcaps/x86-64-v3:/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/glibc-hwcaps/x86-64-v2:/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib		(RUNPATH from file /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libcoreclrtraceptprovider.so)
   4096894:	  trying file=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/glibc-hwcaps/x86-64-v3/liblttng-ust.so.0
   4096894:	  trying file=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/glibc-hwcaps/x86-64-v2/liblttng-ust.so.0
   4096894:	  trying file=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/liblttng-ust.so.0
   4096894:	
   4096894:	find library=liblttng-ust-tracepoint.so.0 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/liblttng-ust-tracepoint.so.0
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/liblttng-ust-tracepoint.so.0
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/liblttng-ust-tracepoint.so.0
   4096894:	 search path=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib:/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/glibc-hwcaps/x86-64-v3:/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/glibc-hwcaps/x86-64-v2:/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib:/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/glibc-hwcaps/x86-64-v3:/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/glibc-hwcaps/x86-64-v2:/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib		(RUNPATH from file /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libcoreclrtraceptprovider.so)
   4096894:	  trying file=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/liblttng-ust-tracepoint.so.0
   4096894:	
   4096894:	find library=libnuma.so.1 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libnuma.so.1
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libnuma.so.1
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libnuma.so.1
   4096894:	 search path=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib:/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/glibc-hwcaps/x86-64-v3:/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/glibc-hwcaps/x86-64-v2:/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib:/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/glibc-hwcaps/x86-64-v3:/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/glibc-hwcaps/x86-64-v2:/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib		(RUNPATH from file /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libcoreclrtraceptprovider.so)
   4096894:	  trying file=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/libnuma.so.1
   4096894:	  trying file=/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/glibc-hwcaps/x86-64-v3/libnuma.so.1
   4096894:	  trying file=/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/glibc-hwcaps/x86-64-v2/libnuma.so.1
   4096894:	  trying file=/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/libnuma.so.1
   4096894:	
   4096894:	find library=liburcu-bp.so.8 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/liburcu-bp.so.8
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/liburcu-bp.so.8
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/liburcu-bp.so.8
   4096894:	 search path=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib:/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib:/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/glibc-hwcaps/x86-64-v3:/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/glibc-hwcaps/x86-64-v2:/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib		(RUNPATH from file /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libcoreclrtraceptprovider.so)
   4096894:	  trying file=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/liburcu-bp.so.8
   4096894:	  trying file=/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/liburcu-bp.so.8
   4096894:	  trying file=/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/glibc-hwcaps/x86-64-v3/liburcu-bp.so.8
   4096894:	  trying file=/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/glibc-hwcaps/x86-64-v2/liburcu-bp.so.8
   4096894:	  trying file=/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/liburcu-bp.so.8
   4096894:	
   4096894:	find library=liburcu-cds.so.8 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/liburcu-cds.so.8
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/liburcu-cds.so.8
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/liburcu-cds.so.8
   4096894:	 search path=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib:/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib:/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib		(RUNPATH from file /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libcoreclrtraceptprovider.so)
   4096894:	  trying file=/nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/liburcu-cds.so.8
   4096894:	  trying file=/nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/liburcu-cds.so.8
   4096894:	  trying file=/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/liburcu-cds.so.8
   4096894:	
   4096894:	find library=libatomic.so.1 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libatomic.so.1
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libatomic.so.1
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libatomic.so.1
   4096894:	 search path=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib		(system search path)
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libatomic.so.1
   4096894:	 search path=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib		(RUNPATH from file /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker)
   4096894:	  trying file=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libatomic.so.1
   4096894:	
   4096894:	find library=liburcu-common.so.8 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/liburcu-common.so.8
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/liburcu-common.so.8
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/liburcu-common.so.8
   4096894:	 search path=/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib		(RUNPATH from file /nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/liblttng-ust.so.0)
   4096894:	  trying file=/nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/liburcu-common.so.8
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/liburcu-common.so.8
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libatomic.so.1
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/liburcu-cds.so.8
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/liburcu-bp.so.8
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/libnuma.so.1
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/liblttng-ust-tracepoint.so.0
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/liblttng-ust.so.0
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libcoreclrtraceptprovider.so
   4096894:	
   4096894:	/nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker: error: symbol lookup error: undefined symbol: DllMain (fatal)
   4096894:	/nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libcoreclr.so: error: symbol lookup error: undefined symbol: PAL_RegisterModule (fatal)
   4096894:	
   4096894:	calling init: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/dotnet/shared/Microsoft.NETCore.App/10.0.10/libSystem.Native.so
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libclrjit.so
   4096894:	
   4096894:	/nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libclrjit.so: error: symbol lookup error: undefined symbol: DllMain (fatal)
   4096894:	/nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker: error: symbol lookup error: undefined symbol: DllMain (fatal)
   4096894:	find library=libc.so [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libc.so
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libc.so
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libc.so
   4096894:	 search path=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib		(system search path)
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so
   4096894:	find library=liblibc.so [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/liblibc.so
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/liblibc.so
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/liblibc.so
   4096894:	 search path=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib		(system search path)
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/liblibc.so
   4096894:	 search path=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib		(RUNPATH from file /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker)
   4096894:	  trying file=/nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/liblibc.so
   4096894:	 search cache=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/etc/ld.so.cache
   4096894:	 search path=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2:/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib		(system search path)
   4096894:	  trying file=/nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/liblibc.so
   4096894:	  trying file=/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/liblibc.so
   4096894:	  trying file=/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/liblibc.so
   4096894:	  trying file=/nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/liblibc.so
   4096894:	
   4096894:	find library=libicudata.so.76 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libicudata.so.76
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libicudata.so.76
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libicudata.so.76
   4096894:	 search path=/nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/glibc-hwcaps/x86-64-v3:/nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/glibc-hwcaps/x86-64-v2:/nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib		(RUNPATH from file /nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/libicuuc.so.76)
   4096894:	  trying file=/nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/glibc-hwcaps/x86-64-v3/libicudata.so.76
   4096894:	  trying file=/nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/glibc-hwcaps/x86-64-v2/libicudata.so.76
   4096894:	  trying file=/nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/libicudata.so.76
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/libicudata.so.76
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/libicuuc.so.76
   4096894:	
   4096894:	/nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/libicuuc.so.76: error: symbol lookup error: undefined symbol: u_strlen (fatal)
   4096894:	
   4096894:	calling init: /nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/libicui18n.so.76
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/dotnet/shared/Microsoft.NETCore.App/10.0.10/libSystem.Security.Cryptography.Native.OpenSsl.so
   4096894:	
   4096894:	find library=libcrypto.so.3 [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libcrypto.so.3
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libcrypto.so.3
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libcrypto.so.3
   4096894:	 search path=/nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/glibc-hwcaps/x86-64-v3:/nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/glibc-hwcaps/x86-64-v2:/nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib		(RUNPATH from file /nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/libssl.so.3)
   4096894:	  trying file=/nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/glibc-hwcaps/x86-64-v3/libcrypto.so.3
   4096894:	  trying file=/nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/glibc-hwcaps/x86-64-v2/libcrypto.so.3
   4096894:	  trying file=/nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/libcrypto.so.3
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/libcrypto.so.3
   4096894:	
   4096894:	
   4096894:	calling init: /nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/libssl.so.3
   4096894:	
   4096894:	/nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/libssl.so.3: error: symbol lookup error: undefined symbol: SSL_state (fatal)
   4096894:	/nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/libssl.so.3: error: symbol lookup error: undefined symbol: ERR_put_error (fatal)
   4096894:	
   4096894:	calling init: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/runtimes/linux-x64/native/libdbgshim.so
   4096894:	
   4096894:	/nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/JetBrains.Debugger.Worker: error: symbol lookup error: undefined symbol: DllMain (fatal)
   4096894:	find library=libmscordaccore.so [0]; searching
   4096894:	 search path=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib:/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib:/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib		(LD_LIBRARY_PATH)
   4096894:	  trying file=/nix/store/rdl1k6c6d5z73bhqp9c76mzji18qyfik-libice-1.1.2/lib/libmscordaccore.so
   4096894:	  trying file=/nix/store/8hvxy41kih6kzzynj1hccpv6ma7w2x45-libsm-1.2.6/lib/libmscordaccore.so
   4096894:	  trying file=/nix/store/l4hfgbi9xp63l9ivzps0pws2p8xyyspx-libx11-1.8.13/lib/libmscordaccore.so
   4096894:	 search path=/nix/store/qh53qh6f4g6j4g9h18i2pr00d183i3ih-dotnet-sdk-11.0.100-preview.6.26359.118/share/dotnet/shared/Microsoft.NETCore.App/11.0.0-preview.6.26359.118/glibc-hwcaps/x86-64-v3:/nix/store/qh53qh6f4g6j4g9h18i2pr00d183i3ih-dotnet-sdk-11.0.100-preview.6.26359.118/share/dotnet/shared/Microsoft.NETCore.App/11.0.0-preview.6.26359.118/glibc-hwcaps/x86-64-v2:/nix/store/qh53qh6f4g6j4g9h18i2pr00d183i3ih-dotnet-sdk-11.0.100-preview.6.26359.118/share/dotnet/shared/Microsoft.NETCore.App/11.0.0-preview.6.26359.118:/nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/glibc-hwcaps/x86-64-v3:/nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/glibc-hwcaps/x86-64-v2:/nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib:/nix/store/w2nk3f7prwzpm6h13rfxh8lh46yfdysj-gcc-15.3.0-lib/lib/glibc-hwcaps/x86-64-v3:/nix/store/w2nk3f7prwzpm6h13rfxh8lh46yfdysj-gcc-15.3.0-lib/lib/glibc-hwcaps/x86-64-v2:/nix/store/w2nk3f7prwzpm6h13rfxh8lh46yfdysj-gcc-15.3.0-lib/lib		(RUNPATH from file /nix/store/qh53qh6f4g6j4g9h18i2pr00d183i3ih-dotnet-sdk-11.0.100-preview.6.26359.118/share/dotnet/shared/Microsoft.NETCore.App/11.0.0-preview.6.26359.118/libmscordbi.so)
   4096894:	  trying file=/nix/store/qh53qh6f4g6j4g9h18i2pr00d183i3ih-dotnet-sdk-11.0.100-preview.6.26359.118/share/dotnet/shared/Microsoft.NETCore.App/11.0.0-preview.6.26359.118/glibc-hwcaps/x86-64-v3/libmscordaccore.so
   4096894:	  trying file=/nix/store/qh53qh6f4g6j4g9h18i2pr00d183i3ih-dotnet-sdk-11.0.100-preview.6.26359.118/share/dotnet/shared/Microsoft.NETCore.App/11.0.0-preview.6.26359.118/glibc-hwcaps/x86-64-v2/libmscordaccore.so
   4096894:	  trying file=/nix/store/qh53qh6f4g6j4g9h18i2pr00d183i3ih-dotnet-sdk-11.0.100-preview.6.26359.118/share/dotnet/shared/Microsoft.NETCore.App/11.0.0-preview.6.26359.118/libmscordaccore.so
   4096894:	
   4096894:	/nix/store/qh53qh6f4g6j4g9h18i2pr00d183i3ih-dotnet-sdk-11.0.100-preview.6.26359.118/share/dotnet/shared/Microsoft.NETCore.App/11.0.0-preview.6.26359.118/libmscordaccore.so: error: symbol lookup error: undefined symbol: _Ux86_64_step (fatal)
   4096894:	
   4096894:	calling fini:  [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/dotnet/host/fxr/10.0.10/libhostfxr.so [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/dotnet/shared/Microsoft.NETCore.App/10.0.10/libhostpolicy.so [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libcoreclr.so [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libcoreclrtraceptprovider.so [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/liblttng-ust.so.0 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/fjm9dv731srb6clhm7kd8kvl5d828kwi-lttng-ust-2.12.2/lib/liblttng-ust-tracepoint.so.0 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/vqvcanqyfn6mfixiy38rpy1vnna2522i-numactl-2.0.18/lib/libnuma.so.1 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/liburcu-cds.so.8 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libatomic.so.1 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/liburcu-bp.so.8 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/rgjb6ycl11na9f6masfmzjawimbx81lg-liburcu-0.15.6/lib/liburcu-common.so.8 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/dotnet/shared/Microsoft.NETCore.App/10.0.10/libSystem.Native.so [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/5806p3qnmr1y46jkndn9n9a5cgzzmhba-dotnet-sdk-10.0.302/share/dotnet/shared/Microsoft.NETCore.App/10.0.10/libclrjit.so [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/libicui18n.so.76 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/libicuuc.so.76 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/z2k0k8idqryrjj09dp7c4brsdc761nm1-icu4c-76.1/lib/libicudata.so.76 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/linux-x64/dotnet/shared/Microsoft.NETCore.App/10.0.10/libSystem.Security.Cryptography.Native.OpenSsl.so [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/libssl.so.3 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/pvxx7066ymzmmrlcfn7yl6kcbqvbc8lw-openssl-3.6.3/lib/libcrypto.so.3 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/403nbm4vb7wwr9lwkr0yajp00153b1n3-rider-2026.2/rider/lib/ReSharperHost/runtimes/linux-x64/native/libdbgshim.so [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libstdc++.so.6 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/7vafhlh0lmcvi75jfyy09qwr4m3x1ks3-gcc-15.2.0-lib/lib/libgcc_s.so.1 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libm.so.6 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libdl.so.2 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/librt.so.1 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libpthread.so.0 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so.6 [0]
   4096894:	
   4096894:	
   4096894:	calling fini: /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/ld-linux-x86-64.so.2 [0]
   4096894:
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.05 (Yarara), 26.05.20260914.c3eea5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/zcqwwq108lzb92fggx0jaymdbb0b1lrb-source`

### Notify maintainers

@corngood 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563805
