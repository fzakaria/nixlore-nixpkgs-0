From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Fri, 13 Mar 2026 16:56:56 +0000
Message-ID: <492341.c4056564514@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4056564514
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ ./result/bin/cliraop -debug 9 -pair 192.168.0.14         [10:49:50.591] main:480 Binding to 192.168.0.101 [en0] with mask 0xffffff00
WARNING: /Users/n8henrie/git/nixpkgs/result/bin/cliraop is loading libcrypto in an unsafe way
Abort trap: 6              ./result/bin/cliraop -debug 9 -pair 192.168.0.14
$ otool -L result/bin/cliraop
result/bin/cliraop:
        /usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 2000.63.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
        /nix/store/jwn3ixc462vg8cbza7jyy21lx9g68ial-openssl-3.6.0/lib/libcrypto.3.dylib (compatibility version 3.0.0, current version 3.0.0)
$ lldb result/bin/cliraop -- -debug 9 -pair 192.168.0.14
(lldb) target create "result/bin/cliraop"
Current executable set to '/Users/n8henrie/git/nixpkgs/result/bin/cliraop' (arm64).
(lldb) settings set -- target.run-args  "-debug" "9" "-pair" "192.168.0.14"
(lldb) r
Process 26989 launched: '/Users/n8henrie/git/nixpkgs/result/bin/cliraop' (arm64)
[10:42:24.682] main:480 Binding to 192.168.0.101 [en0] with mask 0xffffff00
WARNING: /Users/n8henrie/git/nixpkgs/result/bin/cliraop is loading libcrypto in an unsafe way
Process 26989 stopped
* thread #1, queue = 'com.apple.main-thread', stop reason = signal SIGABRT
    frame #0: 0x00000001836a15b0 libsystem_kernel.dylib`__pthread_kill + 8
libsystem_kernel.dylib`__pthread_kill:
->  0x1836a15b0 <+8>:  b.lo   0x1836a15d0               ; <+40>
    0x1836a15b4 <+12>: pacibsp
    0x1836a15b8 <+16>: stp    x29, x30, [sp, #-0x10]!
    0x1836a15bc <+20>: mov    x29, sp
(lldb) bt
* thread #1, queue = 'com.apple.main-thread', stop reason = signal SIGABRT
  * frame #0: 0x00000001836a15b0 libsystem_kernel.dylib`__pthread_kill + 8
    frame #1: 0x00000001836db888 libsystem_pthread.dylib`pthread_kill + 296
    frame #2: 0x00000001835e0850 libsystem_c.dylib`abort + 124
    frame #3: 0x0000000281befeac libcrypto.dylib`__report_load.cold.1 + 52
    frame #4: 0x0000000281befba4 libcrypto.dylib`__report_load + 356
    frame #5: 0x000000018332ec24 dyld`invocation function for block in dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 444
    frame #6: 0x000000018336ce48 dyld`invocation function for block in dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 324
    frame #7: 0x000000018338bc44 dyld`invocation function for block in mach_o::Header::forEachSection(void (mach_o::Header::SectionInfo const&, bool&) block_pointer) const + 312
    frame #8: 0x0000000183388868 dyld`mach_o::Header::forEachLoadCommand(void (load_command const*, bool&) block_pointer) const + 208
    frame #9: 0x000000018338a100 dyld`mach_o::Header::forEachSection(void (mach_o::Header::SectionInfo const&, bool&) block_pointer) const + 124
    frame #10: 0x000000018336c938 dyld`dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 516
    frame #11: 0x000000018332e9dc dyld`dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 172
    frame #12: 0x000000018333a5ec dyld`dyld4::PrebuiltLoader::runInitializers(dyld4::RuntimeState&) const + 44
    frame #13: 0x000000018332f1d0 dyld`dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, lsl::Vector<dyld4::Loader const*>&, lsl::Vector<dyld4::Loader const*>&) const + 380
    frame #14: 0x0000000183333d9c dyld`dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const::$_0::operator()() const + 68
    frame #15: 0x000000018332f4b8 dyld`dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const + 716
    frame #16: 0x000000018335399c dyld`dyld4::APIs::dlopen_from(char const*, int, void*)::$_0::operator()() const + 1740
    frame #17: 0x00000001833482ac dyld`dyld4::APIs::dlopen_from(char const*, int, void*) + 1104
    frame #18: 0x0000000183347db0 dyld`dyld4::APIs::dlopen(char const*, int) + 128
    frame #19: 0x000000010000271c cliraop`cross_ssl_load + 44
    frame #20: 0x0000000100008418 cliraop`main + 4616
    frame #21: 0x0000000183311d54 dyld`start + 7184
(lldb)
```
Here the console log during a crash:
```console
$ log stream --level debug --process cliraop
Filtering the log data using "process BEGINSWITH[cd] "cliraop""
Timestamp                       Thread     Type        Activity             PID    TTL
2026-03-13 10:56:04.903633-0600 0x2b56e2   Debug       0x0                  27833  0    cliraop: (CoreFoundation) [com.apple.CFBundle:loading] main bundle CFBundle 0x104864dd0 </Users/n8henrie/git/nixpkgs/result/bin> (executable, loaded) getting handle 0xfffffffffffffffb
2026-03-13 10:56:04.903985-0600 0x2b56e2   Default     0x0                  27833  0    cliraop: (libxpc.dylib) [com.apple.xpc:connection] [0x104866e90] activating connection: mach=true listener=false peer=false name=com.apple.analyticsd
2026-03-13 10:56:04.904135-0600 0x2b56e2   Info        0x0                  27833  0    cliraop: (CoreAnalytics) [com.apple.CoreAnalytics:client] Daemon status changed from 0 to 1
```
