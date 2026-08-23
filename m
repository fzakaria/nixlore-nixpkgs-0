From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: treefmt: and fmt SIGSEGV for package update textadept
Date: Sun, 23 Aug 2026 14:27:06 +0000
Message-ID: <555755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555755
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I am trying to complete a PR [555186](https://github.com/NixOS/nixpkgs/pull/555186)
But I get a seg fault from both treefmt and fmt.

I see other issues relating to treefmt/fmt but I don't see how I can change anything to avoid the issue for this PR.
eg. fmt package has a number of versions available, but I have no idea how to invoke anything other than version 9.

### Steps to reproduce

Create PR against textadept package and when the auto tests run the test program produces a SIGSEGV.

### Expected behaviour

Auto Tests run normally with no errors.

### Screenshots

_No response_

### Relevant log output
```console
nix develop --command treefmt
path "/home/me/Documents/Nix/nixpkgs/pkgs/by-name/te/textadept" does not contain a 'flake.nix', searching up
INFO config: no tree root specified
INFO config: attempting to resolve tree root using git: git rev-parse --show-toplevel
INFO config: tree root: /home/me/Documents/Nix/nixpkgs
INFO formatter | keep-sorted: 1024 file(s) processed in 964.297779ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 3.998011057s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.180595298s
INFO formatter | keep-sorted: 1024 file(s) processed in 259.364759ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.052926462s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.319277931s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 3.736303596s
INFO formatter | keep-sorted: 1024 file(s) processed in 168.062906ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.480346045s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.515917838s
INFO formatter | keep-sorted: 1024 file(s) processed in 56.808618ms
INFO formatter | keep-sorted: 1024 file(s) processed in 140.335304ms
INFO formatter | keep-sorted: 1024 file(s) processed in 195.024649ms
INFO formatter | keep-sorted: 1024 file(s) processed in 314.552871ms
INFO formatter | keep-sorted: 1024 file(s) processed in 924.122286ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 4.320872716s
unexpected fault address 0x7fffa7aa635b
fatal error: fault
[signal SIGSEGV: segmentation violation code=0x1 addr=0x7fffa7aa635b pc=0x403549]

goroutine 1 gp=0x18b6986001e0 m=10 mp=0x18b698b64008 [running]:
runtime.throw({0x8e78da?, 0x0?})
        runtime/panic.go:1229 +0x48 fp=0x18b698a455e8 sp=0x18b698a455b8 pc=0x489fe8
runtime.sigpanic()
        runtime/signal_unix.go:945 +0x285 fp=0x18b698a45648 sp=0x18b698a455e8 pc=0x48bd65
memeqbody()
        internal/bytealg/equal_amd64.s:115 +0xe9 fp=0x18b698a45650 sp=0x18b698a45648 pc=0x403549
bytes.Equal(...)
        bytes/bytes.go:22
github.com/numtide/treefmt/v2/format.(*scheduler).submit(0x18b698762f00, {0x925490, 0x18b698732050}, 0x18b6993a2c80, {0x18b699601300, 0x4, 0x4})
        github.com/numtide/treefmt/v2/format/scheduler.go:114 +0x266 fp=0x18b698a45718 sp=0x18b698a45650 pc=0x7b9b26
github.com/numtide/treefmt/v2/format.(*CompositeFormatter).Apply(0x18b698762f40, {0x925490, 0x18b698732050}, {0x18b6988a6008, 0x400, 0x18b698649760?})
        github.com/numtide/treefmt/v2/format/composite.go:94 +0x2fa fp=0x18b698a45838 sp=0x18b698a45718 pc=0x7b74da
github.com/numtide/treefmt/v2/cmd/format.Run(0x0?, 0x18b698698b80, 0x18b6987b5b78?, {0x18b698698c40, 0x0, 0x2})
        github.com/numtide/treefmt/v2/cmd/format/format.go:152 +0xa55 fp=0x18b698a45af0 sp=0x18b698a45838 pc=0x7bc035
github.com/numtide/treefmt/v2/cmd.runE(0x18b6986da900, 0x18b698698b80, 0x18b6987a4008, {0x18b698698c40, 0x0, 0x2})
        github.com/numtide/treefmt/v2/cmd/root.go:183 +0x866 fp=0x18b698a45c40 sp=0x18b698a45af0 pc=0x7bd966
github.com/numtide/treefmt/v2/cmd.NewRoot.func1(0x18b6985f8600?, {0x18b698698c40?, 0x7?, 0x8e712c?})
        github.com/numtide/treefmt/v2/cmd/root.go:37 +0x32 fp=0x18b698a45c80 sp=0x18b698a45c40 pc=0x7bd0b2
github.com/spf13/cobra.(*Command).execute(0x18b6987a4008, {0x18b698612160, 0x2, 0x2})
        github.com/spf13/cobra@v1.10.2/command.go:1015 +0xb14 fp=0x18b698a45e28 sp=0x18b698a45c80 pc=0x5f18d4
github.com/spf13/cobra.(*Command).ExecuteC(0x18b6987a4008)
        github.com/spf13/cobra@v1.10.2/command.go:1148 +0x465 fp=0x18b698a45f18 sp=0x18b698a45e28 pc=0x5f2205
github.com/spf13/cobra.(*Command).Execute(0x18b6986001e0?)
        github.com/spf13/cobra@v1.10.2/command.go:1071 +0x13 fp=0x18b698a45f30 sp=0x18b698a45f18 pc=0x5f1cf3
main.main()
        github.com/numtide/treefmt/v2/main.go:12 +0x18 fp=0x18b698a45f48 sp=0x18b698a45f30 pc=0x7bd9f8
runtime.main()
        runtime/proc.go:290 +0x2d5 fp=0x18b698a45fe0 sp=0x18b698a45f48 pc=0x454e75
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698a45fe8 sp=0x18b698a45fe0 pc=0x491581

goroutine 2 gp=0x18b698600d20 m=nil [force gc (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b698678fa8 sp=0x18b698678f88 pc=0x48a10e
runtime.goparkunlock(...)
        runtime/proc.go:468
runtime.forcegchelper()
        runtime/proc.go:375 +0xb3 fp=0x18b698678fe0 sp=0x18b698678fa8 pc=0x455193
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698678fe8 sp=0x18b698678fe0 pc=0x491581
created by runtime.init.7 in goroutine 1
        runtime/proc.go:363 +0x1a

goroutine 3 gp=0x18b6986012c0 m=nil [GC sweep wait]:
runtime.gopark(0xd4d101?, 0xd4d180?, 0x8?, 0x9?, 0x1?)
        runtime/proc.go:462 +0xce fp=0x18b698679788 sp=0x18b698679768 pc=0x48a10e
runtime.goparkunlock(...)
        runtime/proc.go:468
runtime.bgsweep(0x18b698626080)
        runtime/mgcsweep.go:324 +0x151 fp=0x18b6986797c8 sp=0x18b698679788 pc=0x43ee11
runtime.gcenable.gowrap1()
        runtime/mgc.go:214 +0x17 fp=0x18b6986797e0 sp=0x18b6986797c8 pc=0x430177
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b6986797e8 sp=0x18b6986797e0 pc=0x491581
created by runtime.gcenable in goroutine 1
        runtime/mgc.go:214 +0x66

goroutine 4 gp=0x18b6986014a0 m=nil [GC scavenge wait]:
runtime.gopark(0x10000?, 0x91d5c0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b698679f78 sp=0x18b698679f58 pc=0x48a10e
runtime.goparkunlock(...)
        runtime/proc.go:468
runtime.(*scavengerState).park(0xd4dd20)
        runtime/mgcscavenge.go:425 +0x49 fp=0x18b698679fa8 sp=0x18b698679f78 pc=0x43c889
runtime.bgscavenge(0x18b698626080)
        runtime/mgcscavenge.go:658 +0x59 fp=0x18b698679fc8 sp=0x18b698679fa8 pc=0x43ce19
runtime.gcenable.gowrap2()
        runtime/mgc.go:215 +0x17 fp=0x18b698679fe0 sp=0x18b698679fc8 pc=0x430137
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698679fe8 sp=0x18b698679fe0 pc=0x491581
created by runtime.gcenable in goroutine 1
        runtime/mgc.go:215 +0xa5

goroutine 5 gp=0x18b698601a40 m=nil [GOMAXPROCS updater (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b69867a788 sp=0x18b69867a768 pc=0x48a10e
runtime.goparkunlock(...)
        runtime/proc.go:468
runtime.updateMaxProcsGoroutine()
        runtime/proc.go:7095 +0xe7 fp=0x18b69867a7e0 sp=0x18b69867a788 pc=0x463807
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69867a7e8 sp=0x18b69867a7e0 pc=0x491581
created by runtime.defaultGOMAXPROCSUpdateEnable in goroutine 1
        runtime/proc.go:7083 +0x37

goroutine 6 gp=0x18b6986b81e0 m=nil [finalizer wait]:
runtime.gopark(0x464855?, 0x1c8?, 0x20?, 0x10?, 0x18b698678601?)
        runtime/proc.go:462 +0xce fp=0x18b698678620 sp=0x18b698678600 pc=0x48a10e
runtime.runFinalizers()
        runtime/mfinal.go:210 +0x107 fp=0x18b6986787e0 sp=0x18b698678620 pc=0x42f0e7
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b6986787e8 sp=0x18b6986787e0 pc=0x491581
created by runtime.createfing in goroutine 1
        runtime/mfinal.go:172 +0x3d

goroutine 7 gp=0x18b6986b83c0 m=nil [cleanup wait]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b69867af68 sp=0x18b69867af48 pc=0x48a10e
runtime.goparkunlock(...)
        runtime/proc.go:468
runtime.(*cleanupQueue).dequeue(0xd4e1a0)
        runtime/mcleanup.go:522 +0xd4 fp=0x18b69867afa0 sp=0x18b69867af68 pc=0x42be34
runtime.runCleanups()
        runtime/mcleanup.go:718 +0x45 fp=0x18b69867afe0 sp=0x18b69867afa0 pc=0x42c4a5
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69867afe8 sp=0x18b69867afe0 pc=0x491581
created by runtime.(*cleanupQueue).createGs in goroutine 1
        runtime/mcleanup.go:672 +0xa5

goroutine 66 gp=0x18b6986b85a0 m=14 mp=0x18b698701008 [syscall]:
syscall.Syscall6(0xf7, 0x3, 0x18, 0x18b698c8d9c8, 0x4, 0x18b698722900, 0x0)
        syscall/syscall_linux.go:96 +0x39 fp=0x18b698c8d940 sp=0x18b698c8d8e0 pc=0x4ad939
internal/syscall/unix.Waitid(0x18b698c8db18?, 0x65844d?, 0x18b698618d70?, 0x0?, 0x18b69911f808?)
        internal/syscall/unix/waitid_linux.go:18 +0x39 fp=0x18b698c8d998 sp=0x18b698c8d940 pc=0x4c9759
os.(*Process).pidfdWait.func1(...)
        os/pidfd_linux.go:108
os.ignoringEINTR(...)
        os/file_posix.go:263
os.(*Process).pidfdWait(0x18b69931c2c0)
        os/pidfd_linux.go:107 +0x1c7 fp=0x18b698c8daa8 sp=0x18b698c8d998 pc=0x4dba67
os.(*Process).wait(0x658720?)
        os/exec_unix.go:25 +0x1a fp=0x18b698c8dac0 sp=0x18b698c8daa8 pc=0x4d6c7a
os.(*Process).Wait(...)
        os/exec.go:346
os/exec.(*Cmd).Wait(0x18b69904c680)
        os/exec/exec.go:930 +0x45 fp=0x18b698c8db28 sp=0x18b698c8dac0 pc=0x658e25
os/exec.(*Cmd).Run(0x18b69904c680)
        os/exec/exec.go:632 +0x2d fp=0x18b698c8db40 sp=0x18b698c8db28 pc=0x657b0d
os/exec.(*Cmd).CombinedOutput(0x18b69904c680)
        os/exec/exec.go:1047 +0x85 fp=0x18b698c8db68 sp=0x18b698c8db40 pc=0x6596e5
github.com/numtide/treefmt/v2/format.(*Formatter).Apply(0x18b69872c310, {0x925490, 0x18b698732050}, {0x18b698a36008, 0x400, 0x18b698701008?})
        github.com/numtide/treefmt/v2/format/formatter.go:130 +0x3d9 fp=0x18b698c8dcb0 sp=0x18b698c8db68 pc=0x7b84f9
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1-range1({0x18b698a36008?, 0x30?, 0x8ab320?})
        github.com/numtide/treefmt/v2/format/scheduler.go:154 +0x65 fp=0x18b698c8dd20 sp=0x18b698c8dcb0 pc=0x7ba5e5
slices.Chunk[...].func1()
        slices/iter.go:109 +0xad fp=0x18b698c8dd70 sp=0x18b698c8dd20 pc=0x7bb58d
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1()
        github.com/numtide/treefmt/v2/format/scheduler.go:153 +0x21b fp=0x18b698c8df78 sp=0x18b698c8dd70 pc=0x7ba07b
golang.org/x/sync/errgroup.(*Group).Go.func1()
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:93 +0x50 fp=0x18b698c8dfe0 sp=0x18b698c8df78 pc=0x6d51f0
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698c8dfe8 sp=0x18b698c8dfe0 pc=0x491581
created by golang.org/x/sync/errgroup.(*Group).Go in goroutine 1
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:78 +0x95

goroutine 34 gp=0x18b6986b8780 m=4 mp=0x18b69867d808 [syscall]:
runtime.notetsleepg(0xd79be0, 0xffffffffffffffff)
        runtime/lock_futex.go:123 +0x29 fp=0x18b69867bfa0 sp=0x18b69867bf78 pc=0x424849
os/signal.signal_recv()
        runtime/sigqueue.go:152 +0x98 fp=0x18b69867bfc0 sp=0x18b69867bfa0 pc=0x48bf78
os/signal.loop()
        os/signal/signal_unix.go:23 +0x13 fp=0x18b69867bfe0 sp=0x18b69867bfc0 pc=0x6a19b3
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69867bfe8 sp=0x18b69867bfe0 pc=0x491581
created by os/signal.Notify.func1.1 in goroutine 18
        os/signal/signal.go:152 +0x1f

goroutine 18 gp=0x18b6987043c0 m=nil [chan receive]:
runtime.gopark(0x6a163a?, 0x8831e0?, 0x1?, 0xd9?, 0x18b698674770?)
        runtime/proc.go:462 +0xce fp=0x18b6986746e0 sp=0x18b6986746c0 pc=0x48a10e
runtime.chanrecv(0x18b6987a1500, 0x0, 0x1)
        runtime/chan.go:667 +0x4ae fp=0x18b698674758 sp=0x18b6986746e0 pc=0x41e1ae
runtime.chanrecv1(0x18b6987a1500?, 0x18b6986747b0?)
        runtime/chan.go:509 +0x12 fp=0x18b698674780 sp=0x18b698674758 pc=0x41dcd2
github.com/numtide/treefmt/v2/cmd/format.Run.func3()
        github.com/numtide/treefmt/v2/cmd/format/format.go:106 +0x88 fp=0x18b6986747e0 sp=0x18b698674780 pc=0x7bc648
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b6986747e8 sp=0x18b6986747e0 pc=0x491581
created by github.com/numtide/treefmt/v2/cmd/format.Run in goroutine 1
        github.com/numtide/treefmt/v2/cmd/format/format.go:103 +0x629

goroutine 10 gp=0x18b6986b8960 m=nil [select, locked to thread]:
runtime.gopark(0x18b6988887a8?, 0x2?, 0x1?, 0x89?, 0x18b698888794?)
        runtime/proc.go:462 +0xce fp=0x18b698888628 sp=0x18b698888608 pc=0x48a10e
runtime.selectgo(0x18b6988887a8, 0x18b698888790, 0x0?, 0x0, 0x0?, 0x1)
        runtime/select.go:351 +0xaa5 fp=0x18b698888758 sp=0x18b698888628 pc=0x4684e5
runtime.ensureSigM.func1()
        runtime/signal_unix.go:1091 +0x188 fp=0x18b6988887e0 sp=0x18b698888758 pc=0x4848c8
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b6988887e8 sp=0x18b6988887e0 pc=0x491581
created by runtime.ensureSigM in goroutine 18
        runtime/signal_unix.go:1074 +0xc5

goroutine 100 gp=0x18b6987045a0 m=nil [IO wait]:
runtime.gopark(0x18b698d5c000?, 0x18b698688be0?, 0xec?, 0x7c?, 0xb?)
        runtime/proc.go:462 +0xce fp=0x18b698688ba8 sp=0x18b698688b88 pc=0x48a10e
runtime.netpollblock(0x4abb98?, 0x41aec6?, 0x0?)
        runtime/netpoll.go:575 +0xf7 fp=0x18b698688be0 sp=0x18b698688ba8 pc=0x44d977
internal/poll.runtime_pollWait(0x7fffb116d400, 0x72)
        runtime/netpoll.go:351 +0x85 fp=0x18b698688c00 sp=0x18b698688be0 pc=0x489325
internal/poll.(*pollDesc).wait(0x18b698cbe420?, 0x18b698d5c000?, 0x1)
        internal/poll/fd_poll_runtime.go:84 +0x27 fp=0x18b698688c28 sp=0x18b698688c00 pc=0x4caae7
internal/poll.(*pollDesc).waitRead(...)
        internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0x18b698cbe420, {0x18b698d5c000, 0x200, 0x200})
        internal/poll/fd_unix.go:165 +0x2ae fp=0x18b698688cc0 sp=0x18b698688c28 pc=0x4cbd0e
os.(*File).read(...)
        os/file_posix.go:30
os.(*File).Read(0x18b6991db860, {0x18b698d5c000?, 0x0?, 0x0?})
        os/file.go:144 +0x4f fp=0x18b698688d00 sp=0x18b698688cc0 pc=0x4d736f
os.fileWithoutWriteTo.Read({{}, 0x18b698c3a2d0?}, {0x18b698d5c000?, 0x4238ff?, 0x8748a0?})
        <autogenerated>:1 +0x18 fp=0x18b698688d30 sp=0x18b698688d00 pc=0x4e0eb8
bytes.(*Buffer).ReadFrom(0x18b698c3a2d0, {0x921840, 0x18b6991db860})
        bytes/buffer.go:229 +0x98 fp=0x18b698688d88 sp=0x18b698688d30 pc=0x52bfd8
io.copyBuffer({0x921c40, 0x18b698c3a2d0}, {0x921840, 0x18b6991db860}, {0x0, 0x0, 0x0})
        io/io.go:415 +0x151 fp=0x18b698688e00 sp=0x18b698688d88 pc=0x4c4f71
io.Copy(...)
        io/io.go:388
os.genericWriteTo(0x18b6991db860?, {0x921c40?, 0x18b698c3a2d0?})
        os/file.go:295 +0x35 fp=0x18b698688e48 sp=0x18b698688e00 pc=0x4d7c95
os.(*File).WriteTo(0x18b6991db860, {0x921c40, 0x18b698c3a2d0})
        os/file.go:273 +0x9c fp=0x18b698688e88 sp=0x18b698688e48 pc=0x4d7bdc
io.copyBuffer({0x921c40, 0x18b698c3a2d0}, {0x9218c0, 0x18b6991db860}, {0x0, 0x0, 0x0})
        io/io.go:411 +0x9d fp=0x18b698688f00 sp=0x18b698688e88 pc=0x4c4ebd
io.Copy(...)
        io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
        os/exec/exec.go:602 +0x34 fp=0x18b698688f60 sp=0x18b698688f00 pc=0x657a94
os/exec.(*Cmd).Start.func2(0x0?)
        os/exec/exec.go:757 +0x2c fp=0x18b698688fc8 sp=0x18b698688f60 pc=0x65866c
os/exec.(*Cmd).Start.gowrap1()
        os/exec/exec.go:769 +0x1b fp=0x18b698688fe0 sp=0x18b698688fc8 pc=0x65861b
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698688fe8 sp=0x18b698688fe0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 25
        os/exec/exec.go:756 +0x92e

goroutine 11 gp=0x18b698704780 m=7 mp=0x18b6986af008 [syscall]:
syscall.Syscall6(0xf7, 0x3, 0xc, 0x18b69868ddd0, 0x4, 0x18b698636360, 0x0)
        syscall/syscall_linux.go:96 +0x39 fp=0x18b69868dd48 sp=0x18b69868dce8 pc=0x4ad939
internal/syscall/unix.Waitid(0x18b69868df20?, 0x65844d?, 0x18b6986190e0?, 0x1?, 0x18b6986ac7e0?)
        internal/syscall/unix/waitid_linux.go:18 +0x39 fp=0x18b69868dda0 sp=0x18b69868dd48 pc=0x4c9759
os.(*Process).pidfdWait.func1(...)
        os/pidfd_linux.go:108
os.ignoringEINTR(...)
        os/file_posix.go:263
os.(*Process).pidfdWait(0x18b698652d40)
        os/pidfd_linux.go:107 +0x1c7 fp=0x18b69868deb0 sp=0x18b69868dda0 pc=0x4dba67
os.(*Process).wait(0x658720?)
        os/exec_unix.go:25 +0x1a fp=0x18b69868dec8 sp=0x18b69868deb0 pc=0x4d6c7a
os.(*Process).Wait(...)
        os/exec.go:346
os/exec.(*Cmd).Wait(0x18b6986e36c0)
        os/exec/exec.go:930 +0x45 fp=0x18b69868df30 sp=0x18b69868dec8 pc=0x658e25
os/exec.(*Cmd).Run(0x18b6986e36c0)
        os/exec/exec.go:632 +0x2d fp=0x18b69868df48 sp=0x18b69868df30 pc=0x657b0d
github.com/numtide/treefmt/v2/walk.NewGitReader.func1()
        github.com/numtide/treefmt/v2/walk/git.go:169 +0x25 fp=0x18b69868df78 sp=0x18b69868df48 pc=0x6da865
golang.org/x/sync/errgroup.(*Group).Go.func1()
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:93 +0x50 fp=0x18b69868dfe0 sp=0x18b69868df78 pc=0x6d51f0
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69868dfe8 sp=0x18b69868dfe0 pc=0x491581
created by golang.org/x/sync/errgroup.(*Group).Go in goroutine 1
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:78 +0x95

goroutine 12 gp=0x18b6986b8f00 m=21 mp=0x18b698990008 [syscall]:
syscall.Syscall(0x4a, 0x3, 0x0, 0x0)
        syscall/syscall_linux.go:74 +0x25 fp=0x18b698a41b20 sp=0x18b698a41ac0 pc=0x4ad8a5
syscall.Fsync(0x18b698a41b90?)
        syscall/zsyscall_linux_amd64.go:463 +0x25 fp=0x18b698a41b50 sp=0x18b698a41b20 pc=0x4ab6c5
internal/poll.(*FD).Fsync.func1(...)
        internal/poll/fd_fsync_posix.go:18
internal/poll.ignoringEINTR(...)
        internal/poll/fd_posix.go:74
internal/poll.(*FD).Fsync(0x10d?)
        internal/poll/fd_fsync_posix.go:17 +0xe7 fp=0x18b698a41bc0 sp=0x18b698a41b50 pc=0x4ca2e7
os.(*File).Sync(0x18b698702018)
        os/file_posix.go:167 +0x3b fp=0x18b698a41bf8 sp=0x18b698a41bc0 pc=0x4d8f1b
go.etcd.io/bbolt.(*DB).grow(0x18b698744008, 0x80e000)
        go.etcd.io/bbolt@v1.4.3/db.go:1212 +0x2ab fp=0x18b698a41cc8 sp=0x18b698a41bf8 pc=0x6c7b2b
go.etcd.io/bbolt.(*Tx).Commit(0x18b698cfc000)
        go.etcd.io/bbolt@v1.4.3/tx.go:235 +0x4a5 fp=0x18b698a41e48 sp=0x18b698a41cc8 pc=0x6cd5c5
go.etcd.io/bbolt.(*DB).Update(0x0?, 0x18b699111f40)
        go.etcd.io/bbolt@v1.4.3/db.go:915 +0xca fp=0x18b698a41eb0 sp=0x18b698a41e48 pc=0x6c640a
github.com/numtide/treefmt/v2/walk.(*CachedReader).process.func1(...)
        github.com/numtide/treefmt/v2/walk/cached.go:54
github.com/numtide/treefmt/v2/walk.(*CachedReader).process(0x18b698652c40)
        github.com/numtide/treefmt/v2/walk/cached.go:76 +0x16e fp=0x18b698a41f60 sp=0x18b698a41eb0 pc=0x6d7e0e
github.com/numtide/treefmt/v2/walk.(*CachedReader).process-fm()
        <autogenerated>:1 +0x17 fp=0x18b698a41f78 sp=0x18b698a41f60 pc=0x6de377
golang.org/x/sync/errgroup.(*Group).Go.func1()
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:93 +0x50 fp=0x18b698a41fe0 sp=0x18b698a41f78 pc=0x6d51f0
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698a41fe8 sp=0x18b698a41fe0 pc=0x491581
created by golang.org/x/sync/errgroup.(*Group).Go in goroutine 1
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:78 +0x95

goroutine 13 gp=0x18b6986b90e0 m=nil [select]:
runtime.gopark(0x18b69868ecf8?, 0x2?, 0xe0?, 0x90?, 0x18b69868ecbc?)
        runtime/proc.go:462 +0xce fp=0x18b69868eb50 sp=0x18b69868eb30 pc=0x48a10e
runtime.selectgo(0x18b69868ecf8, 0x18b69868ecb8, 0x7fffac05bc01?, 0x1, 0x422e86?, 0x1)
        runtime/select.go:351 +0xaa5 fp=0x18b69868ec80 sp=0x18b69868eb50 pc=0x4684e5
io.(*pipe).write(0x18b6986ac780, {0x18b698980000, 0x8000, 0x8000})
        io/pipe.go:86 +0x1e5 fp=0x18b69868ed58 sp=0x18b69868ec80 pc=0x4c6aa5
io.(*PipeWriter).Write(0xd3c9f0?, {0x18b698980000?, 0x4ad801?, 0x18b698675720?})
        io/pipe.go:161 +0x1a fp=0x18b69868ed88 sp=0x18b69868ed58 pc=0x4c6efa
io.copyBuffer({0x922200, 0x18b6986ac780}, {0x921840, 0x18b6985fe3c0}, {0x0, 0x0, 0x0})
        io/io.go:431 +0x1d4 fp=0x18b69868ee00 sp=0x18b69868ed88 pc=0x4c4ff4
io.Copy(...)
        io/io.go:388
os.genericWriteTo(0x18b6985fe3c0?, {0x922200?, 0x18b6986ac780?})
        os/file.go:295 +0x35 fp=0x18b69868ee48 sp=0x18b69868ee00 pc=0x4d7c95
os.(*File).WriteTo(0x18b6985fe3c0, {0x922200, 0x18b6986ac780})
        os/file.go:273 +0x9c fp=0x18b69868ee88 sp=0x18b69868ee48 pc=0x4d7bdc
io.copyBuffer({0x922200, 0x18b6986ac780}, {0x9218c0, 0x18b6985fe3c0}, {0x0, 0x0, 0x0})
        io/io.go:411 +0x9d fp=0x18b69868ef00 sp=0x18b69868ee88 pc=0x4c4ebd
io.Copy(...)
        io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
        os/exec/exec.go:602 +0x34 fp=0x18b69868ef60 sp=0x18b69868ef00 pc=0x657a94
os/exec.(*Cmd).Start.func2(0x18b698675798?)
        os/exec/exec.go:757 +0x2c fp=0x18b69868efc8 sp=0x18b69868ef60 pc=0x65866c
os/exec.(*Cmd).Start.gowrap1()
        os/exec/exec.go:769 +0x1b fp=0x18b69868efe0 sp=0x18b69868efc8 pc=0x65861b
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69868efe8 sp=0x18b69868efe0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 11
        os/exec/exec.go:756 +0x92e

goroutine 50 gp=0x18b698b60000 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b698884740 sp=0x18b698884720 pc=0x48a10e
runtime.gcBgMarkWorker(0x18b698b5e070)
        runtime/mgc.go:1791 +0xeb fp=0x18b6988847c8 sp=0x18b698884740 pc=0x432c4b
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1695 +0x17 fp=0x18b6988847e0 sp=0x18b6988847c8 pc=0x432b37
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b6988847e8 sp=0x18b6988847e0 pc=0x491581
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1695 +0x105

goroutine 51 gp=0x18b698b601e0 m=nil [GC worker (idle)]:
runtime.gopark(0x19635e679c3d?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b698884f40 sp=0x18b698884f20 pc=0x48a10e
runtime.gcBgMarkWorker(0x18b698b5e070)
        runtime/mgc.go:1791 +0xeb fp=0x18b698884fc8 sp=0x18b698884f40 pc=0x432c4b
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1695 +0x17 fp=0x18b698884fe0 sp=0x18b698884fc8 pc=0x432b37
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698884fe8 sp=0x18b698884fe0 pc=0x491581
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1695 +0x105

goroutine 52 gp=0x18b698b603c0 m=nil [GC worker (idle)]:
runtime.gopark(0x19635e679e34?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b698885740 sp=0x18b698885720 pc=0x48a10e
runtime.gcBgMarkWorker(0x18b698b5e070)
        runtime/mgc.go:1791 +0xeb fp=0x18b6988857c8 sp=0x18b698885740 pc=0x432c4b
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1695 +0x17 fp=0x18b6988857e0 sp=0x18b6988857c8 pc=0x432b37
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b6988857e8 sp=0x18b6988857e0 pc=0x491581
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1695 +0x105

goroutine 53 gp=0x18b698b605a0 m=nil [GC worker (idle)]:
runtime.gopark(0x19635ea084de?, 0x3?, 0x20?, 0x1a?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b698885f40 sp=0x18b698885f20 pc=0x48a10e
runtime.gcBgMarkWorker(0x18b698b5e070)
        runtime/mgc.go:1791 +0xeb fp=0x18b698885fc8 sp=0x18b698885f40 pc=0x432c4b
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1695 +0x17 fp=0x18b698885fe0 sp=0x18b698885fc8 pc=0x432b37
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698885fe8 sp=0x18b698885fe0 pc=0x491581
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1695 +0x105

goroutine 54 gp=0x18b698b60780 m=nil [GC worker (idle)]:
runtime.gopark(0x19635e97bfad?, 0x18b698b62800?, 0x1c?, 0xa?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b698886740 sp=0x18b698886720 pc=0x48a10e
runtime.gcBgMarkWorker(0x18b698b5e070)
        runtime/mgc.go:1791 +0xeb fp=0x18b6988867c8 sp=0x18b698886740 pc=0x432c4b
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1695 +0x17 fp=0x18b6988867e0 sp=0x18b6988867c8 pc=0x432b37
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b6988867e8 sp=0x18b6988867e0 pc=0x491581
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1695 +0x105

goroutine 55 gp=0x18b698b60960 m=nil [GC worker (idle)]:
runtime.gopark(0x19635eafd2e8?, 0x3?, 0x8e?, 0xd0?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b698886f40 sp=0x18b698886f20 pc=0x48a10e
runtime.gcBgMarkWorker(0x18b698b5e070)
        runtime/mgc.go:1791 +0xeb fp=0x18b698886fc8 sp=0x18b698886f40 pc=0x432c4b
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1695 +0x17 fp=0x18b698886fe0 sp=0x18b698886fc8 pc=0x432b37
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698886fe8 sp=0x18b698886fe0 pc=0x491581
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1695 +0x105

goroutine 56 gp=0x18b698b60b40 m=nil [GC worker (idle)]:
runtime.gopark(0x19635e880b0a?, 0x3?, 0xc9?, 0x2f?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b698887740 sp=0x18b698887720 pc=0x48a10e
runtime.gcBgMarkWorker(0x18b698b5e070)
        runtime/mgc.go:1791 +0xeb fp=0x18b6988877c8 sp=0x18b698887740 pc=0x432c4b
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1695 +0x17 fp=0x18b6988877e0 sp=0x18b6988877c8 pc=0x432b37
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b6988877e8 sp=0x18b6988877e0 pc=0x491581
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1695 +0x105

goroutine 57 gp=0x18b698b60d20 m=nil [GC worker (idle)]:
runtime.gopark(0x91c418?, 0x18b698b62e00?, 0x1c?, 0xa?, 0x0?)
        runtime/proc.go:462 +0xce fp=0x18b698887f40 sp=0x18b698887f20 pc=0x48a10e
runtime.gcBgMarkWorker(0x18b698b5e070)
        runtime/mgc.go:1791 +0xeb fp=0x18b698887fc8 sp=0x18b698887f40 pc=0x432c4b
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1695 +0x17 fp=0x18b698887fe0 sp=0x18b698887fc8 pc=0x432b37
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698887fe8 sp=0x18b698887fe0 pc=0x491581
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1695 +0x105

goroutine 45 gp=0x18b6987050e0 m=nil [IO wait]:
runtime.gopark(0x91c6f0?, 0x7fffb116d820?, 0x2?, 0x2?, 0x5?)
        runtime/proc.go:462 +0xce fp=0x18b698becba8 sp=0x18b698becb88 pc=0x48a10e
runtime.netpollblock(0x4abb98?, 0x41aec6?, 0x0?)
        runtime/netpoll.go:575 +0xf7 fp=0x18b698becbe0 sp=0x18b698becba8 pc=0x44d977
internal/poll.runtime_pollWait(0x7fffb116d800, 0x72)
        runtime/netpoll.go:351 +0x85 fp=0x18b698becc00 sp=0x18b698becbe0 pc=0x489325
internal/poll.(*pollDesc).wait(0x18b69873e480?, 0x18b699208a00?, 0x1)
        internal/poll/fd_poll_runtime.go:84 +0x27 fp=0x18b698becc28 sp=0x18b698becc00 pc=0x4caae7
internal/poll.(*pollDesc).waitRead(...)
        internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0x18b69873e480, {0x18b699208a00, 0x200, 0x200})
        internal/poll/fd_unix.go:165 +0x2ae fp=0x18b698beccc0 sp=0x18b698becc28 pc=0x4cbd0e
os.(*File).read(...)
        os/file_posix.go:30
os.(*File).Read(0x18b6990840c0, {0x18b699208a00?, 0x0?, 0x0?})
        os/file.go:144 +0x4f fp=0x18b698becd00 sp=0x18b698beccc0 pc=0x4d736f
os.fileWithoutWriteTo.Read({{}, 0x18b6988e8330?}, {0x18b699208a00?, 0x4238ff?, 0x8748a0?})
        <autogenerated>:1 +0x18 fp=0x18b698becd30 sp=0x18b698becd00 pc=0x4e0eb8
bytes.(*Buffer).ReadFrom(0x18b6988e8330, {0x921840, 0x18b6990840c0})
        bytes/buffer.go:229 +0x98 fp=0x18b698becd88 sp=0x18b698becd30 pc=0x52bfd8
io.copyBuffer({0x921c40, 0x18b6988e8330}, {0x921840, 0x18b6990840c0}, {0x0, 0x0, 0x0})
        io/io.go:415 +0x151 fp=0x18b698bece00 sp=0x18b698becd88 pc=0x4c4f71
io.Copy(...)
        io/io.go:388
os.genericWriteTo(0x18b6990840c0?, {0x921c40?, 0x18b6988e8330?})
        os/file.go:295 +0x35 fp=0x18b698bece48 sp=0x18b698bece00 pc=0x4d7c95
os.(*File).WriteTo(0x18b6990840c0, {0x921c40, 0x18b6988e8330})
        os/file.go:273 +0x9c fp=0x18b698bece88 sp=0x18b698bece48 pc=0x4d7bdc
io.copyBuffer({0x921c40, 0x18b6988e8330}, {0x9218c0, 0x18b6990840c0}, {0x0, 0x0, 0x0})
        io/io.go:411 +0x9d fp=0x18b698becf00 sp=0x18b698bece88 pc=0x4c4ebd
io.Copy(...)
        io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
        os/exec/exec.go:602 +0x34 fp=0x18b698becf60 sp=0x18b698becf00 pc=0x657a94
os/exec.(*Cmd).Start.func2(0x0?)
        os/exec/exec.go:757 +0x2c fp=0x18b698becfc8 sp=0x18b698becf60 pc=0x65866c
os/exec.(*Cmd).Start.gowrap1()
        os/exec/exec.go:769 +0x1b fp=0x18b698becfe0 sp=0x18b698becfc8 pc=0x65861b
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698becfe8 sp=0x18b698becfe0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 66
        os/exec/exec.go:756 +0x92e

goroutine 101 gp=0x18b6987052c0 m=nil [select]:
runtime.gopark(0x18b698db0738?, 0x2?, 0x0?, 0x0?, 0x18b698db06bc?)
        runtime/proc.go:462 +0xce fp=0x18b698db0550 sp=0x18b698db0530 pc=0x48a10e
runtime.selectgo(0x18b698db0738, 0x18b698db06b8, 0x0?, 0x1, 0x0?, 0x1)
        runtime/select.go:351 +0xaa5 fp=0x18b698db0680 sp=0x18b698db0550 pc=0x4684e5
os/exec.(*Cmd).watchCtx(0x18b69876d1e0, 0x18b698b062a0)
        os/exec/exec.go:797 +0xb1 fp=0x18b698db07c0 sp=0x18b698db0680 pc=0x658931
os/exec.(*Cmd).Start.gowrap2()
        os/exec/exec.go:783 +0x1b fp=0x18b698db07e0 sp=0x18b698db07c0 pc=0x6585db
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698db07e8 sp=0x18b698db07e0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 25
        os/exec/exec.go:783 +0x8f5

goroutine 23 gp=0x18b6987054a0 m=18 mp=0x18b698815008 [syscall]:
syscall.Syscall6(0xf7, 0x3, 0x13, 0x18b698ce59c8, 0x4, 0x18b6987222d0, 0x0)
        syscall/syscall_linux.go:96 +0x39 fp=0x18b698ce5940 sp=0x18b698ce58e0 pc=0x4ad939
internal/syscall/unix.Waitid(0x18b698ce5b18?, 0x65844d?, 0x18b698618d70?, 0x0?, 0x18b699496808?)
        internal/syscall/unix/waitid_linux.go:18 +0x39 fp=0x18b698ce5998 sp=0x18b698ce5940 pc=0x4c9759
os.(*Process).pidfdWait.func1(...)
        os/pidfd_linux.go:108
os.ignoringEINTR(...)
        os/file_posix.go:263
os.(*Process).pidfdWait(0x18b69931c080)
        os/pidfd_linux.go:107 +0x1c7 fp=0x18b698ce5aa8 sp=0x18b698ce5998 pc=0x4dba67
os.(*Process).wait(0x658720?)
        os/exec_unix.go:25 +0x1a fp=0x18b698ce5ac0 sp=0x18b698ce5aa8 pc=0x4d6c7a
os.(*Process).Wait(...)
        os/exec.go:346
os/exec.(*Cmd).Wait(0x18b69904c1a0)
        os/exec/exec.go:930 +0x45 fp=0x18b698ce5b28 sp=0x18b698ce5ac0 pc=0x658e25
os/exec.(*Cmd).Run(0x18b69904c1a0)
        os/exec/exec.go:632 +0x2d fp=0x18b698ce5b40 sp=0x18b698ce5b28 pc=0x657b0d
os/exec.(*Cmd).CombinedOutput(0x18b69904c1a0)
        os/exec/exec.go:1047 +0x85 fp=0x18b698ce5b68 sp=0x18b698ce5b40 pc=0x6596e5
github.com/numtide/treefmt/v2/format.(*Formatter).Apply(0x18b69872c310, {0x925490, 0x18b698732050}, {0x18b6988aaa08, 0x400, 0x18b698815008?})
        github.com/numtide/treefmt/v2/format/formatter.go:130 +0x3d9 fp=0x18b698ce5cb0 sp=0x18b698ce5b68 pc=0x7b84f9
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1-range1({0x18b6988aaa08?, 0x30?, 0x8ab320?})
        github.com/numtide/treefmt/v2/format/scheduler.go:154 +0x65 fp=0x18b698ce5d20 sp=0x18b698ce5cb0 pc=0x7ba5e5
slices.Chunk[...].func1()
        slices/iter.go:109 +0xad fp=0x18b698ce5d70 sp=0x18b698ce5d20 pc=0x7bb58d
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1()
        github.com/numtide/treefmt/v2/format/scheduler.go:153 +0x21b fp=0x18b698ce5f78 sp=0x18b698ce5d70 pc=0x7ba07b
golang.org/x/sync/errgroup.(*Group).Go.func1()
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:93 +0x50 fp=0x18b698ce5fe0 sp=0x18b698ce5f78 pc=0x6d51f0
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698ce5fe8 sp=0x18b698ce5fe0 pc=0x491581
created by golang.org/x/sync/errgroup.(*Group).Go in goroutine 1
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:78 +0x95

goroutine 59 gp=0x18b698904960 m=nil [select]:
runtime.gopark(0x18b69888b738?, 0x2?, 0x0?, 0x0?, 0x18b69888b6bc?)
        runtime/proc.go:462 +0xce fp=0x18b69888b550 sp=0x18b69888b530 pc=0x48a10e
runtime.selectgo(0x18b69888b738, 0x18b69888b6b8, 0x0?, 0x1, 0x0?, 0x1)
        runtime/select.go:351 +0xaa5 fp=0x18b69888b680 sp=0x18b69888b550 pc=0x4684e5
os/exec.(*Cmd).watchCtx(0x18b69876c1a0, 0x18b698b06150)
        os/exec/exec.go:797 +0xb1 fp=0x18b69888b7c0 sp=0x18b69888b680 pc=0x658931
os/exec.(*Cmd).Start.gowrap2()
        os/exec/exec.go:783 +0x1b fp=0x18b69888b7e0 sp=0x18b69888b7c0 pc=0x6585db
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69888b7e8 sp=0x18b69888b7e0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 30
        os/exec/exec.go:783 +0x8f5

goroutine 24 gp=0x18b698705680 m=11 mp=0x18b698700808 [syscall]:
syscall.Syscall6(0xf7, 0x3, 0x19, 0x18b69946b9c8, 0x4, 0x18b6987223f0, 0x0)
        syscall/syscall_linux.go:96 +0x39 fp=0x18b69946b940 sp=0x18b69946b8e0 pc=0x4ad939
internal/syscall/unix.Waitid(0x18b69946bb18?, 0x65844d?, 0x18b698618d70?, 0x0?, 0x18b69949b008?)
        internal/syscall/unix/waitid_linux.go:18 +0x39 fp=0x18b69946b998 sp=0x18b69946b940 pc=0x4c9759
os.(*Process).pidfdWait.func1(...)
        os/pidfd_linux.go:108
os.ignoringEINTR(...)
        os/file_posix.go:263
os.(*Process).pidfdWait(0x18b69931c140)
        os/pidfd_linux.go:107 +0x1c7 fp=0x18b69946baa8 sp=0x18b69946b998 pc=0x4dba67
os.(*Process).wait(0x658720?)
        os/exec_unix.go:25 +0x1a fp=0x18b69946bac0 sp=0x18b69946baa8 pc=0x4d6c7a
os.(*Process).Wait(...)
        os/exec.go:346
os/exec.(*Cmd).Wait(0x18b69904c340)
        os/exec/exec.go:930 +0x45 fp=0x18b69946bb28 sp=0x18b69946bac0 pc=0x658e25
os/exec.(*Cmd).Run(0x18b69904c340)
        os/exec/exec.go:632 +0x2d fp=0x18b69946bb40 sp=0x18b69946bb28 pc=0x657b0d
os/exec.(*Cmd).CombinedOutput(0x18b69904c340)
        os/exec/exec.go:1047 +0x85 fp=0x18b69946bb68 sp=0x18b69946bb40 pc=0x6596e5
github.com/numtide/treefmt/v2/format.(*Formatter).Apply(0x18b69872c310, {0x925490, 0x18b698732050}, {0x18b6988acf08, 0x400, 0x18b698700808?})
        github.com/numtide/treefmt/v2/format/formatter.go:130 +0x3d9 fp=0x18b69946bcb0 sp=0x18b69946bb68 pc=0x7b84f9
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1-range1({0x18b6988acf08?, 0x30?, 0x8ab320?})
        github.com/numtide/treefmt/v2/format/scheduler.go:154 +0x65 fp=0x18b69946bd20 sp=0x18b69946bcb0 pc=0x7ba5e5
slices.Chunk[...].func1()
        slices/iter.go:109 +0xad fp=0x18b69946bd70 sp=0x18b69946bd20 pc=0x7bb58d
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1()
        github.com/numtide/treefmt/v2/format/scheduler.go:153 +0x21b fp=0x18b69946bf78 sp=0x18b69946bd70 pc=0x7ba07b
golang.org/x/sync/errgroup.(*Group).Go.func1()
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:93 +0x50 fp=0x18b69946bfe0 sp=0x18b69946bf78 pc=0x6d51f0
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69946bfe8 sp=0x18b69946bfe0 pc=0x491581
created by golang.org/x/sync/errgroup.(*Group).Go in goroutine 1
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:78 +0x95

goroutine 41 gp=0x18b6988183c0 m=nil [IO wait]:
runtime.gopark(0x18b699208000?, 0x18b698828be0?, 0xec?, 0x7c?, 0xb?)
        runtime/proc.go:462 +0xce fp=0x18b698828ba8 sp=0x18b698828b88 pc=0x48a10e
runtime.netpollblock(0x4abb98?, 0x41aec6?, 0x0?)
        runtime/netpoll.go:575 +0xf7 fp=0x18b698828be0 sp=0x18b698828ba8 pc=0x44d977
internal/poll.runtime_pollWait(0x7fffb116dc00, 0x72)
        runtime/netpoll.go:351 +0x85 fp=0x18b698828c00 sp=0x18b698828be0 pc=0x489325
internal/poll.(*pollDesc).wait(0x18b69873e240?, 0x18b699208000?, 0x1)
        internal/poll/fd_poll_runtime.go:84 +0x27 fp=0x18b698828c28 sp=0x18b698828c00 pc=0x4caae7
internal/poll.(*pollDesc).waitRead(...)
        internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0x18b69873e240, {0x18b699208000, 0x200, 0x200})
        internal/poll/fd_unix.go:165 +0x2ae fp=0x18b698828cc0 sp=0x18b698828c28 pc=0x4cbd0e
os.(*File).read(...)
        os/file_posix.go:30
os.(*File).Read(0x18b699084060, {0x18b699208000?, 0x0?, 0x0?})
        os/file.go:144 +0x4f fp=0x18b698828d00 sp=0x18b698828cc0 pc=0x4d736f
os.fileWithoutWriteTo.Read({{}, 0x18b6988e81b0?}, {0x18b699208000?, 0x4238ff?, 0x8748a0?})
        <autogenerated>:1 +0x18 fp=0x18b698828d30 sp=0x18b698828d00 pc=0x4e0eb8
bytes.(*Buffer).ReadFrom(0x18b6988e81b0, {0x921840, 0x18b699084060})
        bytes/buffer.go:229 +0x98 fp=0x18b698828d88 sp=0x18b698828d30 pc=0x52bfd8
io.copyBuffer({0x921c40, 0x18b6988e81b0}, {0x921840, 0x18b699084060}, {0x0, 0x0, 0x0})
        io/io.go:415 +0x151 fp=0x18b698828e00 sp=0x18b698828d88 pc=0x4c4f71
io.Copy(...)
        io/io.go:388
os.genericWriteTo(0x18b699084060?, {0x921c40?, 0x18b6988e81b0?})
        os/file.go:295 +0x35 fp=0x18b698828e48 sp=0x18b698828e00 pc=0x4d7c95
os.(*File).WriteTo(0x18b699084060, {0x921c40, 0x18b6988e81b0})
        os/file.go:273 +0x9c fp=0x18b698828e88 sp=0x18b698828e48 pc=0x4d7bdc
io.copyBuffer({0x921c40, 0x18b6988e81b0}, {0x9218c0, 0x18b699084060}, {0x0, 0x0, 0x0})
        io/io.go:411 +0x9d fp=0x18b698828f00 sp=0x18b698828e88 pc=0x4c4ebd
io.Copy(...)
        io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
        os/exec/exec.go:602 +0x34 fp=0x18b698828f60 sp=0x18b698828f00 pc=0x657a94
os/exec.(*Cmd).Start.func2(0x18b698d5b030?)
        os/exec/exec.go:757 +0x2c fp=0x18b698828fc8 sp=0x18b698828f60 pc=0x65866c
os/exec.(*Cmd).Start.gowrap1()
        os/exec/exec.go:769 +0x1b fp=0x18b698828fe0 sp=0x18b698828fc8 pc=0x65861b
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698828fe8 sp=0x18b698828fe0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 24
        os/exec/exec.go:756 +0x92e

goroutine 40 gp=0x18b6988185a0 m=nil [select]:
runtime.gopark(0x18b698db1f38?, 0x2?, 0x0?, 0x0?, 0x18b698db1ebc?)
        runtime/proc.go:462 +0xce fp=0x18b69868ad50 sp=0x18b69868ad30 pc=0x48a10e
runtime.selectgo(0x18b69868af38, 0x18b698db1eb8, 0x0?, 0x1, 0x0?, 0x1)
        runtime/select.go:351 +0xaa5 fp=0x18b69868ae80 sp=0x18b69868ad50 pc=0x4684e5
os/exec.(*Cmd).watchCtx(0x18b69904c1a0, 0x18b698b0e0e0)
        os/exec/exec.go:797 +0xb1 fp=0x18b69868afc0 sp=0x18b69868ae80 pc=0x658931
os/exec.(*Cmd).Start.gowrap2()
        os/exec/exec.go:783 +0x1b fp=0x18b69868afe0 sp=0x18b69868afc0 pc=0x6585db
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69868afe8 sp=0x18b69868afe0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 23
        os/exec/exec.go:783 +0x8f5

goroutine 25 gp=0x18b698705860 m=16 mp=0x18b698901008 [syscall]:
syscall.Syscall6(0xf7, 0x3, 0x1a, 0x18b698c919c8, 0x4, 0x18b698636900, 0x0)
        syscall/syscall_linux.go:96 +0x39 fp=0x18b698c91940 sp=0x18b698c918e0 pc=0x4ad939
internal/syscall/unix.Waitid(0x18b698c91b18?, 0x65844d?, 0x18b698618d70?, 0x0?, 0x18b699223008?)
        internal/syscall/unix/waitid_linux.go:18 +0x39 fp=0x18b698c91998 sp=0x18b698c91940 pc=0x4c9759
os.(*Process).pidfdWait.func1(...)
        os/pidfd_linux.go:108
os.ignoringEINTR(...)
        os/file_posix.go:263
os.(*Process).pidfdWait(0x18b6991f41c0)
        os/pidfd_linux.go:107 +0x1c7 fp=0x18b698c91aa8 sp=0x18b698c91998 pc=0x4dba67
os.(*Process).wait(0x658720?)
        os/exec_unix.go:25 +0x1a fp=0x18b698c91ac0 sp=0x18b698c91aa8 pc=0x4d6c7a
os.(*Process).Wait(...)
        os/exec.go:346
os/exec.(*Cmd).Wait(0x18b69876d1e0)
        os/exec/exec.go:930 +0x45 fp=0x18b698c91b28 sp=0x18b698c91ac0 pc=0x658e25
os/exec.(*Cmd).Run(0x18b69876d1e0)
        os/exec/exec.go:632 +0x2d fp=0x18b698c91b40 sp=0x18b698c91b28 pc=0x657b0d
os/exec.(*Cmd).CombinedOutput(0x18b69876d1e0)
        os/exec/exec.go:1047 +0x85 fp=0x18b698c91b68 sp=0x18b698c91b40 pc=0x6596e5
github.com/numtide/treefmt/v2/format.(*Formatter).Apply(0x18b69872c310, {0x925490, 0x18b698732050}, {0x18b6988af408, 0x400, 0x18b698901008?})
        github.com/numtide/treefmt/v2/format/formatter.go:130 +0x3d9 fp=0x18b698c91cb0 sp=0x18b698c91b68 pc=0x7b84f9
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1-range1({0x18b6988af408?, 0x30?, 0x8ab320?})
        github.com/numtide/treefmt/v2/format/scheduler.go:154 +0x65 fp=0x18b698c91d20 sp=0x18b698c91cb0 pc=0x7ba5e5
slices.Chunk[...].func1()
        slices/iter.go:109 +0xad fp=0x18b698c91d70 sp=0x18b698c91d20 pc=0x7bb58d
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1()
        github.com/numtide/treefmt/v2/format/scheduler.go:153 +0x21b fp=0x18b698c91f78 sp=0x18b698c91d70 pc=0x7ba07b
golang.org/x/sync/errgroup.(*Group).Go.func1()
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:93 +0x50 fp=0x18b698c91fe0 sp=0x18b698c91f78 pc=0x6d51f0
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698c91fe8 sp=0x18b698c91fe0 pc=0x491581
created by golang.org/x/sync/errgroup.(*Group).Go in goroutine 1
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:78 +0x95

goroutine 67 gp=0x18b6989050e0 m=9 mp=0x18b698900808 [syscall]:
syscall.Syscall6(0xf7, 0x3, 0x16, 0x18b69932d9c8, 0x4, 0x18b6987226c0, 0x0)
        syscall/syscall_linux.go:96 +0x39 fp=0x18b69932d940 sp=0x18b69932d8e0 pc=0x4ad939
internal/syscall/unix.Waitid(0x18b69932db18?, 0x65844d?, 0x18b698618d70?, 0x0?, 0x18b69949f808?)
        internal/syscall/unix/waitid_linux.go:18 +0x39 fp=0x18b69932d998 sp=0x18b69932d940 pc=0x4c9759
os.(*Process).pidfdWait.func1(...)
        os/pidfd_linux.go:108
os.ignoringEINTR(...)
        os/file_posix.go:263
os.(*Process).pidfdWait(0x18b69931c200)
        os/pidfd_linux.go:107 +0x1c7 fp=0x18b69932daa8 sp=0x18b69932d998 pc=0x4dba67
os.(*Process).wait(0x658720?)
        os/exec_unix.go:25 +0x1a fp=0x18b69932dac0 sp=0x18b69932daa8 pc=0x4d6c7a
os.(*Process).Wait(...)
        os/exec.go:346
os/exec.(*Cmd).Wait(0x18b69904c4e0)
        os/exec/exec.go:930 +0x45 fp=0x18b69932db28 sp=0x18b69932dac0 pc=0x658e25
os/exec.(*Cmd).Run(0x18b69904c4e0)
        os/exec/exec.go:632 +0x2d fp=0x18b69932db40 sp=0x18b69932db28 pc=0x657b0d
os/exec.(*Cmd).CombinedOutput(0x18b69904c4e0)
        os/exec/exec.go:1047 +0x85 fp=0x18b69932db68 sp=0x18b69932db40 pc=0x6596e5
github.com/numtide/treefmt/v2/format.(*Formatter).Apply(0x18b69872c310, {0x925490, 0x18b698732050}, {0x18b698d88508, 0x400, 0x18b698900808?})
        github.com/numtide/treefmt/v2/format/formatter.go:130 +0x3d9 fp=0x18b69932dcb0 sp=0x18b69932db68 pc=0x7b84f9
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1-range1({0x18b698d88508?, 0x30?, 0x8ab320?})
        github.com/numtide/treefmt/v2/format/scheduler.go:154 +0x65 fp=0x18b69932dd20 sp=0x18b69932dcb0 pc=0x7ba5e5
slices.Chunk[...].func1()
        slices/iter.go:109 +0xad fp=0x18b69932dd70 sp=0x18b69932dd20 pc=0x7bb58d
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1()
        github.com/numtide/treefmt/v2/format/scheduler.go:153 +0x21b fp=0x18b69932df78 sp=0x18b69932dd70 pc=0x7ba07b
golang.org/x/sync/errgroup.(*Group).Go.func1()
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:93 +0x50 fp=0x18b69932dfe0 sp=0x18b69932df78 pc=0x6d51f0
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69932dfe8 sp=0x18b69932dfe0 pc=0x491581
created by golang.org/x/sync/errgroup.(*Group).Go in goroutine 1
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:78 +0x95

goroutine 43 gp=0x18b698705a40 m=nil [IO wait]:
runtime.gopark(0x91c6f0?, 0x7fffb116d220?, 0x2?, 0x2?, 0x5?)
        runtime/proc.go:462 +0xce fp=0x18b69882aba8 sp=0x18b69882ab88 pc=0x48a10e
runtime.netpollblock(0x4abb98?, 0x41aec6?, 0x0?)
        runtime/netpoll.go:575 +0xf7 fp=0x18b69882abe0 sp=0x18b69882aba8 pc=0x44d977
internal/poll.runtime_pollWait(0x7fffb116d200, 0x72)
        runtime/netpoll.go:351 +0x85 fp=0x18b69882ac00 sp=0x18b69882abe0 pc=0x489325
internal/poll.(*pollDesc).wait(0x18b69873e360?, 0x18b699208800?, 0x1)
        internal/poll/fd_poll_runtime.go:84 +0x27 fp=0x18b69882ac28 sp=0x18b69882ac00 pc=0x4caae7
internal/poll.(*pollDesc).waitRead(...)
        internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0x18b69873e360, {0x18b699208800, 0x200, 0x200})
        internal/poll/fd_unix.go:165 +0x2ae fp=0x18b69882acc0 sp=0x18b69882ac28 pc=0x4cbd0e
os.(*File).read(...)
        os/file_posix.go:30
os.(*File).Read(0x18b699084090, {0x18b699208800?, 0x0?, 0x0?})
        os/file.go:144 +0x4f fp=0x18b69882ad00 sp=0x18b69882acc0 pc=0x4d736f
os.fileWithoutWriteTo.Read({{}, 0x18b6988e8270?}, {0x18b699208800?, 0x4238ff?, 0x8748a0?})
        <autogenerated>:1 +0x18 fp=0x18b69882ad30 sp=0x18b69882ad00 pc=0x4e0eb8
bytes.(*Buffer).ReadFrom(0x18b6988e8270, {0x921840, 0x18b699084090})
        bytes/buffer.go:229 +0x98 fp=0x18b69882ad88 sp=0x18b69882ad30 pc=0x52bfd8
io.copyBuffer({0x921c40, 0x18b6988e8270}, {0x921840, 0x18b699084090}, {0x0, 0x0, 0x0})
        io/io.go:415 +0x151 fp=0x18b69882ae00 sp=0x18b69882ad88 pc=0x4c4f71
io.Copy(...)
        io/io.go:388
os.genericWriteTo(0x18b699084090?, {0x921c40?, 0x18b6988e8270?})
        os/file.go:295 +0x35 fp=0x18b69882ae48 sp=0x18b69882ae00 pc=0x4d7c95
os.(*File).WriteTo(0x18b699084090, {0x921c40, 0x18b6988e8270})
        os/file.go:273 +0x9c fp=0x18b69882ae88 sp=0x18b69882ae48 pc=0x4d7bdc
io.copyBuffer({0x921c40, 0x18b6988e8270}, {0x9218c0, 0x18b699084090}, {0x0, 0x0, 0x0})
        io/io.go:411 +0x9d fp=0x18b69882af00 sp=0x18b69882ae88 pc=0x4c4ebd
io.Copy(...)
        io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
        os/exec/exec.go:602 +0x34 fp=0x18b69882af60 sp=0x18b69882af00 pc=0x657a94
os/exec.(*Cmd).Start.func2(0x0?)
        os/exec/exec.go:757 +0x2c fp=0x18b69882afc8 sp=0x18b69882af60 pc=0x65866c
os/exec.(*Cmd).Start.gowrap1()
        os/exec/exec.go:769 +0x1b fp=0x18b69882afe0 sp=0x18b69882afc8 pc=0x65861b
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69882afe8 sp=0x18b69882afe0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 67
        os/exec/exec.go:756 +0x92e

goroutine 39 gp=0x18b698705c20 m=nil [IO wait]:
runtime.gopark(0x91c6f0?, 0x7fffb116da20?, 0x2?, 0x2?, 0x5?)
        runtime/proc.go:462 +0xce fp=0x18b698bedba8 sp=0x18b698bedb88 pc=0x48a10e
runtime.netpollblock(0x4abb98?, 0x41aec6?, 0x0?)
        runtime/netpoll.go:575 +0xf7 fp=0x18b698bedbe0 sp=0x18b698bedba8 pc=0x44d977
internal/poll.runtime_pollWait(0x7fffb116da00, 0x72)
        runtime/netpoll.go:351 +0x85 fp=0x18b698bedc00 sp=0x18b698bedbe0 pc=0x489325
internal/poll.(*pollDesc).wait(0x18b69873e0c0?, 0x18b698c7e600?, 0x1)
        internal/poll/fd_poll_runtime.go:84 +0x27 fp=0x18b698bedc28 sp=0x18b698bedc00 pc=0x4caae7
internal/poll.(*pollDesc).waitRead(...)
        internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0x18b69873e0c0, {0x18b698c7e600, 0x200, 0x200})
        internal/poll/fd_unix.go:165 +0x2ae fp=0x18b698bedcc0 sp=0x18b698bedc28 pc=0x4cbd0e
os.(*File).read(...)
        os/file_posix.go:30
os.(*File).Read(0x18b699084018, {0x18b698c7e600?, 0x487cc5?, 0x0?})
        os/file.go:144 +0x4f fp=0x18b698bedd00 sp=0x18b698bedcc0 pc=0x4d736f
os.fileWithoutWriteTo.Read({{}, 0x18b6988e80f0?}, {0x18b698c7e600?, 0x4238ff?, 0x8748a0?})
        <autogenerated>:1 +0x18 fp=0x18b698bedd30 sp=0x18b698bedd00 pc=0x4e0eb8
bytes.(*Buffer).ReadFrom(0x18b6988e80f0, {0x921840, 0x18b699084018})
        bytes/buffer.go:229 +0x98 fp=0x18b698bedd88 sp=0x18b698bedd30 pc=0x52bfd8
io.copyBuffer({0x921c40, 0x18b6988e80f0}, {0x921840, 0x18b699084018}, {0x0, 0x0, 0x0})
        io/io.go:415 +0x151 fp=0x18b698bede00 sp=0x18b698bedd88 pc=0x4c4f71
io.Copy(...)
        io/io.go:388
os.genericWriteTo(0x18b699084018?, {0x921c40?, 0x18b6988e80f0?})
        os/file.go:295 +0x35 fp=0x18b698bede48 sp=0x18b698bede00 pc=0x4d7c95
os.(*File).WriteTo(0x18b699084018, {0x921c40, 0x18b6988e80f0})
        os/file.go:273 +0x9c fp=0x18b698bede88 sp=0x18b698bede48 pc=0x4d7bdc
io.copyBuffer({0x921c40, 0x18b6988e80f0}, {0x9218c0, 0x18b699084018}, {0x0, 0x0, 0x0})
        io/io.go:411 +0x9d fp=0x18b698bedf00 sp=0x18b698bede88 pc=0x4c4ebd
io.Copy(...)
        io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
        os/exec/exec.go:602 +0x34 fp=0x18b698bedf60 sp=0x18b698bedf00 pc=0x657a94
os/exec.(*Cmd).Start.func2(0x18b698b0e000?)
        os/exec/exec.go:757 +0x2c fp=0x18b698bedfc8 sp=0x18b698bedf60 pc=0x65866c
os/exec.(*Cmd).Start.gowrap1()
        os/exec/exec.go:769 +0x1b fp=0x18b698bedfe0 sp=0x18b698bedfc8 pc=0x65861b
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698bedfe8 sp=0x18b698bedfe0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 23
        os/exec/exec.go:756 +0x92e

goroutine 68 gp=0x18b6989052c0 m=15 mp=0x18b698701808 [syscall]:
syscall.Syscall6(0xf7, 0x3, 0x17, 0x18b6993319c8, 0x4, 0x18b69919a120, 0x0)
        syscall/syscall_linux.go:96 +0x39 fp=0x18b699331940 sp=0x18b6993318e0 pc=0x4ad939
internal/syscall/unix.Waitid(0x18b699331b18?, 0x65844d?, 0x18b698618d70?, 0x0?, 0x18b699116808?)
        internal/syscall/unix/waitid_linux.go:18 +0x39 fp=0x18b699331998 sp=0x18b699331940 pc=0x4c9759
os.(*Process).pidfdWait.func1(...)
        os/pidfd_linux.go:108
os.ignoringEINTR(...)
        os/file_posix.go:263
os.(*Process).pidfdWait(0x18b6989d6240)
        os/pidfd_linux.go:107 +0x1c7 fp=0x18b699331aa8 sp=0x18b699331998 pc=0x4dba67
os.(*Process).wait(0x658720?)
        os/exec_unix.go:25 +0x1a fp=0x18b699331ac0 sp=0x18b699331aa8 pc=0x4d6c7a
os.(*Process).Wait(...)
        os/exec.go:346
os/exec.(*Cmd).Wait(0x18b6986e21a0)
        os/exec/exec.go:930 +0x45 fp=0x18b699331b28 sp=0x18b699331ac0 pc=0x658e25
os/exec.(*Cmd).Run(0x18b6986e21a0)
        os/exec/exec.go:632 +0x2d fp=0x18b699331b40 sp=0x18b699331b28 pc=0x657b0d
os/exec.(*Cmd).CombinedOutput(0x18b6986e21a0)
        os/exec/exec.go:1047 +0x85 fp=0x18b699331b68 sp=0x18b699331b40 pc=0x6596e5
github.com/numtide/treefmt/v2/format.(*Formatter).Apply(0x18b69872c310, {0x925490, 0x18b698732050}, {0x18b6988b1908, 0x400, 0x18b698701808?})
        github.com/numtide/treefmt/v2/format/formatter.go:130 +0x3d9 fp=0x18b699331cb0 sp=0x18b699331b68 pc=0x7b84f9
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1-range1({0x18b6988b1908?, 0x30?, 0x8ab320?})
        github.com/numtide/treefmt/v2/format/scheduler.go:154 +0x65 fp=0x18b699331d20 sp=0x18b699331cb0 pc=0x7ba5e5
slices.Chunk[...].func1()
        slices/iter.go:109 +0xad fp=0x18b699331d70 sp=0x18b699331d20 pc=0x7bb58d
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1()
        github.com/numtide/treefmt/v2/format/scheduler.go:153 +0x21b fp=0x18b699331f78 sp=0x18b699331d70 pc=0x7ba07b
golang.org/x/sync/errgroup.(*Group).Go.func1()
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:93 +0x50 fp=0x18b699331fe0 sp=0x18b699331f78 pc=0x6d51f0
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b699331fe8 sp=0x18b699331fe0 pc=0x491581
created by golang.org/x/sync/errgroup.(*Group).Go in goroutine 1
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:78 +0x95

goroutine 90 gp=0x18b698b61680 m=nil [IO wait]:
runtime.gopark(0x91c6f0?, 0x7fffb116d020?, 0x2?, 0x2?, 0x5?)
        runtime/proc.go:462 +0xce fp=0x18b698be6ba8 sp=0x18b698be6b88 pc=0x48a10e
runtime.netpollblock(0x4abb98?, 0x41aec6?, 0x0?)
        runtime/netpoll.go:575 +0xf7 fp=0x18b698be6be0 sp=0x18b698be6ba8 pc=0x44d977
internal/poll.runtime_pollWait(0x7fffb116d000, 0x72)
        runtime/netpoll.go:351 +0x85 fp=0x18b698be6c00 sp=0x18b698be6be0 pc=0x489325
internal/poll.(*pollDesc).wait(0x18b698c4e1e0?, 0x18b699182200?, 0x1)
        internal/poll/fd_poll_runtime.go:84 +0x27 fp=0x18b698be6c28 sp=0x18b698be6c00 pc=0x4caae7
internal/poll.(*pollDesc).waitRead(...)
        internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0x18b698c4e1e0, {0x18b699182200, 0x200, 0x200})
        internal/poll/fd_unix.go:165 +0x2ae fp=0x18b698be6cc0 sp=0x18b698be6c28 pc=0x4cbd0e
os.(*File).read(...)
        os/file_posix.go:30
os.(*File).Read(0x18b698c204f0, {0x18b699182200?, 0x0?, 0x0?})
        os/file.go:144 +0x4f fp=0x18b698be6d00 sp=0x18b698be6cc0 pc=0x4d736f
os.fileWithoutWriteTo.Read({{}, 0x18b698ff81b0?}, {0x18b699182200?, 0x4238ff?, 0x8748a0?})
        <autogenerated>:1 +0x18 fp=0x18b698be6d30 sp=0x18b698be6d00 pc=0x4e0eb8
bytes.(*Buffer).ReadFrom(0x18b698ff81b0, {0x921840, 0x18b698c204f0})
        bytes/buffer.go:229 +0x98 fp=0x18b698be6d88 sp=0x18b698be6d30 pc=0x52bfd8
io.copyBuffer({0x921c40, 0x18b698ff81b0}, {0x921840, 0x18b698c204f0}, {0x0, 0x0, 0x0})
        io/io.go:415 +0x151 fp=0x18b698be6e00 sp=0x18b698be6d88 pc=0x4c4f71
io.Copy(...)
        io/io.go:388
os.genericWriteTo(0x18b698c204f0?, {0x921c40?, 0x18b698ff81b0?})
        os/file.go:295 +0x35 fp=0x18b698be6e48 sp=0x18b698be6e00 pc=0x4d7c95
os.(*File).WriteTo(0x18b698c204f0, {0x921c40, 0x18b698ff81b0})
        os/file.go:273 +0x9c fp=0x18b698be6e88 sp=0x18b698be6e48 pc=0x4d7bdc
io.copyBuffer({0x921c40, 0x18b698ff81b0}, {0x9218c0, 0x18b698c204f0}, {0x0, 0x0, 0x0})
        io/io.go:411 +0x9d fp=0x18b698be6f00 sp=0x18b698be6e88 pc=0x4c4ebd
io.Copy(...)
        io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
        os/exec/exec.go:602 +0x34 fp=0x18b698be6f60 sp=0x18b698be6f00 pc=0x657a94
os/exec.(*Cmd).Start.func2(0x18b698d5b030?)
        os/exec/exec.go:757 +0x2c fp=0x18b698be6fc8 sp=0x18b698be6f60 pc=0x65866c
os/exec.(*Cmd).Start.gowrap1()
        os/exec/exec.go:769 +0x1b fp=0x18b698be6fe0 sp=0x18b698be6fc8 pc=0x65861b
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698be6fe8 sp=0x18b698be6fe0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 68
        os/exec/exec.go:756 +0x92e

goroutine 30 gp=0x18b6989054a0 m=13 mp=0x18b6986af808 [syscall]:
syscall.Syscall6(0xf7, 0x3, 0x15, 0x18b69946f9c8, 0x4, 0x18b6986362d0, 0x0)
        syscall/syscall_linux.go:96 +0x39 fp=0x18b69946f940 sp=0x18b69946f8e0 pc=0x4ad939
internal/syscall/unix.Waitid(0x18b69946fb18?, 0x65844d?, 0x18b698618d70?, 0x0?, 0x18b699401008?)
        internal/syscall/unix/waitid_linux.go:18 +0x39 fp=0x18b69946f998 sp=0x18b69946f940 pc=0x4c9759
os.(*Process).pidfdWait.func1(...)
        os/pidfd_linux.go:108
os.ignoringEINTR(...)
        os/file_posix.go:263
os.(*Process).pidfdWait(0x18b6991f4080)
        os/pidfd_linux.go:107 +0x1c7 fp=0x18b69946faa8 sp=0x18b69946f998 pc=0x4dba67
os.(*Process).wait(0x658720?)
        os/exec_unix.go:25 +0x1a fp=0x18b69946fac0 sp=0x18b69946faa8 pc=0x4d6c7a
os.(*Process).Wait(...)
        os/exec.go:346
os/exec.(*Cmd).Wait(0x18b69876c1a0)
        os/exec/exec.go:930 +0x45 fp=0x18b69946fb28 sp=0x18b69946fac0 pc=0x658e25
os/exec.(*Cmd).Run(0x18b69876c1a0)
        os/exec/exec.go:632 +0x2d fp=0x18b69946fb40 sp=0x18b69946fb28 pc=0x657b0d
os/exec.(*Cmd).CombinedOutput(0x18b69876c1a0)
        os/exec/exec.go:1047 +0x85 fp=0x18b69946fb68 sp=0x18b69946fb40 pc=0x6596e5
github.com/numtide/treefmt/v2/format.(*Formatter).Apply(0x18b69872c310, {0x925490, 0x18b698732050}, {0x18b698f80008, 0x400, 0x18b6986af808?})
        github.com/numtide/treefmt/v2/format/formatter.go:130 +0x3d9 fp=0x18b69946fcb0 sp=0x18b69946fb68 pc=0x7b84f9
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1-range1({0x18b698f80008?, 0x30?, 0x8ab320?})
        github.com/numtide/treefmt/v2/format/scheduler.go:154 +0x65 fp=0x18b69946fd20 sp=0x18b69946fcb0 pc=0x7ba5e5
slices.Chunk[...].func1()
        slices/iter.go:109 +0xad fp=0x18b69946fd70 sp=0x18b69946fd20 pc=0x7bb58d
github.com/numtide/treefmt/v2/format.(*scheduler).submit.(*scheduler).schedule.func1()
        github.com/numtide/treefmt/v2/format/scheduler.go:153 +0x21b fp=0x18b69946ff78 sp=0x18b69946fd70 pc=0x7ba07b
golang.org/x/sync/errgroup.(*Group).Go.func1()
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:93 +0x50 fp=0x18b69946ffe0 sp=0x18b69946ff78 pc=0x6d51f0
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b69946ffe8 sp=0x18b69946ffe0 pc=0x491581
created by golang.org/x/sync/errgroup.(*Group).Go in goroutine 1
        golang.org/x/sync@v0.20.0/errgroup/errgroup.go:78 +0x95

goroutine 58 gp=0x18b698818b40 m=nil [IO wait]:
runtime.gopark(0x18b698c7e000?, 0x18b698bebbe0?, 0xec?, 0x7c?, 0xb?)
        runtime/proc.go:462 +0xce fp=0x18b698bebba8 sp=0x18b698bebb88 pc=0x48a10e
runtime.netpollblock(0x4abb98?, 0x41aec6?, 0x0?)
        runtime/netpoll.go:575 +0xf7 fp=0x18b698bebbe0 sp=0x18b698bebba8 pc=0x44d977
internal/poll.runtime_pollWait(0x7fffb116ce00, 0x72)
        runtime/netpoll.go:351 +0x85 fp=0x18b698bebc00 sp=0x18b698bebbe0 pc=0x489325
internal/poll.(*pollDesc).wait(0x18b698cbe060?, 0x18b698c7e000?, 0x1)
        internal/poll/fd_poll_runtime.go:84 +0x27 fp=0x18b698bebc28 sp=0x18b698bebc00 pc=0x4caae7
internal/poll.(*pollDesc).waitRead(...)
        internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0x18b698cbe060, {0x18b698c7e000, 0x200, 0x200})
        internal/poll/fd_unix.go:165 +0x2ae fp=0x18b698bebcc0 sp=0x18b698bebc28 pc=0x4cbd0e
os.(*File).read(...)
        os/file_posix.go:30
os.(*File).Read(0x18b6991db800, {0x18b698c7e000?, 0x0?, 0x0?})
        os/file.go:144 +0x4f fp=0x18b698bebd00 sp=0x18b698bebcc0 pc=0x4d736f
os.fileWithoutWriteTo.Read({{}, 0x18b698c3a090?}, {0x18b698c7e000?, 0x4238ff?, 0x8748a0?})
        <autogenerated>:1 +0x18 fp=0x18b698bebd30 sp=0x18b698bebd00 pc=0x4e0eb8
bytes.(*Buffer).ReadFrom(0x18b698c3a090, {0x921840, 0x18b6991db800})
        bytes/buffer.go:229 +0x98 fp=0x18b698bebd88 sp=0x18b698bebd30 pc=0x52bfd8
io.copyBuffer({0x921c40, 0x18b698c3a090}, {0x921840, 0x18b6991db800}, {0x0, 0x0, 0x0})
        io/io.go:415 +0x151 fp=0x18b698bebe00 sp=0x18b698bebd88 pc=0x4c4f71
io.Copy(...)
        io/io.go:388
os.genericWriteTo(0x18b6991db800?, {0x921c40?, 0x18b698c3a090?})
        os/file.go:295 +0x35 fp=0x18b698bebe48 sp=0x18b698bebe00 pc=0x4d7c95
os.(*File).WriteTo(0x18b6991db800, {0x921c40, 0x18b698c3a090})
        os/file.go:273 +0x9c fp=0x18b698bebe88 sp=0x18b698bebe48 pc=0x4d7bdc
io.copyBuffer({0x921c40, 0x18b698c3a090}, {0x9218c0, 0x18b6991db800}, {0x0, 0x0, 0x0})
        io/io.go:411 +0x9d fp=0x18b698bebf00 sp=0x18b698bebe88 pc=0x4c4ebd
io.Copy(...)
        io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
        os/exec/exec.go:602 +0x34 fp=0x18b698bebf60 sp=0x18b698bebf00 pc=0x657a94
os/exec.(*Cmd).Start.func2(0x0?)
        os/exec/exec.go:757 +0x2c fp=0x18b698bebfc8 sp=0x18b698bebf60 pc=0x65866c
os/exec.(*Cmd).Start.gowrap1()
        os/exec/exec.go:769 +0x1b fp=0x18b698bebfe0 sp=0x18b698bebfc8 pc=0x65861b
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698bebfe8 sp=0x18b698bebfe0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 30
        os/exec/exec.go:756 +0x92e

goroutine 108 gp=0x18b698818d20 m=nil [IO wait]:
runtime.gopark(0x91c6f0?, 0x7fffac0e5a20?, 0x2?, 0x2?, 0x5?)
        runtime/proc.go:462 +0xce fp=0x18b698beaba8 sp=0x18b698beab88 pc=0x48a10e
runtime.netpollblock(0x4abb98?, 0x41aec6?, 0x0?)
        runtime/netpoll.go:575 +0xf7 fp=0x18b698beabe0 sp=0x18b698beaba8 pc=0x44d977
internal/poll.runtime_pollWait(0x7fffac0e5a00, 0x72)
        runtime/netpoll.go:351 +0x85 fp=0x18b698beac00 sp=0x18b698beabe0 pc=0x489325
internal/poll.(*pollDesc).wait(0x18b69938c060?, 0x18b699208c00?, 0x1)
        internal/poll/fd_poll_runtime.go:84 +0x27 fp=0x18b698beac28 sp=0x18b698beac00 pc=0x4caae7
internal/poll.(*pollDesc).waitRead(...)
        internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0x18b69938c060, {0x18b699208c00, 0x200, 0x200})
        internal/poll/fd_unix.go:165 +0x2ae fp=0x18b698beacc0 sp=0x18b698beac28 pc=0x4cbd0e
os.(*File).read(...)
        os/file_posix.go:30
os.(*File).Read(0x18b698d01f60, {0x18b699208c00?, 0x0?, 0x0?})
        os/file.go:144 +0x4f fp=0x18b698bead00 sp=0x18b698beacc0 pc=0x4d736f
os.fileWithoutWriteTo.Read({{}, 0x18b698ff8060?}, {0x18b699208c00?, 0x4238ff?, 0x8748a0?})
        <autogenerated>:1 +0x18 fp=0x18b698bead30 sp=0x18b698bead00 pc=0x4e0eb8
bytes.(*Buffer).ReadFrom(0x18b698ff8060, {0x921840, 0x18b698d01f60})
        bytes/buffer.go:229 +0x98 fp=0x18b698bead88 sp=0x18b698bead30 pc=0x52bfd8
io.copyBuffer({0x921c40, 0x18b698ff8060}, {0x921840, 0x18b698d01f60}, {0x0, 0x0, 0x0})
        io/io.go:415 +0x151 fp=0x18b698beae00 sp=0x18b698bead88 pc=0x4c4f71
io.Copy(...)
        io/io.go:388
os.genericWriteTo(0x18b698d01f60?, {0x921c40?, 0x18b698ff8060?})
        os/file.go:295 +0x35 fp=0x18b698beae48 sp=0x18b698beae00 pc=0x4d7c95
os.(*File).WriteTo(0x18b698d01f60, {0x921c40, 0x18b698ff8060})
        os/file.go:273 +0x9c fp=0x18b698beae88 sp=0x18b698beae48 pc=0x4d7bdc
io.copyBuffer({0x921c40, 0x18b698ff8060}, {0x9218c0, 0x18b698d01f60}, {0x0, 0x0, 0x0})
        io/io.go:411 +0x9d fp=0x18b698beaf00 sp=0x18b698beae88 pc=0x4c4ebd
io.Copy(...)
        io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
        os/exec/exec.go:602 +0x34 fp=0x18b698beaf60 sp=0x18b698beaf00 pc=0x657a94
os/exec.(*Cmd).Start.func2(0x18b698b06540?)
        os/exec/exec.go:757 +0x2c fp=0x18b698beafc8 sp=0x18b698beaf60 pc=0x65866c
os/exec.(*Cmd).Start.gowrap1()
        os/exec/exec.go:769 +0x1b fp=0x18b698beafe0 sp=0x18b698beafc8 pc=0x65861b
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x18b698beafe8 sp=0x18b698beafe0 pc=0x491581
created by os/exec.(*Cmd).Start in goroutine 71
        os/exec/exec.go:756 +0x92e

goroutine 71 gp=0x18b698905680 m=12 mp=0x18b698814008 [syscall]:
syscall.Syscall6(0xf7, 0x3, 0x1b, 0x18b6986899c8, 0x4, 0x18b69919a1b0, 0x0)
        syscall/syscall_linux.go:96 +0x39 fp=0x18b698689940 sp=0x18b6986898e0 pc=0x4ad939
internal/syscall/unix.Waitid(0x18b698689b18?, 0x65844d?, 0x18b69863c300?, 0x0?, 0x18b69921e808?)
        internal/syscall/unix/waitid_linux.go:18 +0x39 fp=0x18b698689998 sp=0x18b698689940 pc=0x4c9759
os.(*Process).pidfdWait.func1(...)
        os/pidfd_linux.go:108
os.ignoringEINTR(...)
        os/file_posix.go:263
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11pre1058091.ffb3c9b700e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"musnix, nixos"`
 - nixpkgs: `/nix/store/1g8b85rc4640ajfnw7x1004k8za90b7w-nixos/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/555755
