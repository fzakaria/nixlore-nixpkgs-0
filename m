From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene-stt: 0.1 -> 0.3
Date: Thu, 21 Aug 2025 10:30:57 +0000
Message-ID: <434332.c3209973550@nixpkgs.nixlore.dev>
In-Reply-To: <434332@nixpkgs.nixlore.dev>
References: <434332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434332#issuecomment-3209973550
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I'm testing this incorrectly, but this apparently segfaults, both for the new and old versions.

### Get a whisper model

1. `git clone https://github.com/ggml-org/whisper.cpp.git`
2. `cd whisper.cpp/models`
3. `./download-ggml-model.sh tiny`
4. `cp ./ggml-tiny.bin /path/to/nixpkgs`

### Test galene-stt
```shellSession
./result/bin/galene-stt -model ./ggml-tiny.bin https://galene.org:8443/group/public/stt/
```
Logs
```shellSession
whisper_init_from_file_with_params_no_state: loading model from './ggml-tiny.bin'
whisper_init_with_params_no_state: use gpu    = 1
whisper_init_with_params_no_state: flash attn = 0
whisper_init_with_params_no_state: gpu_device = 0
whisper_init_with_params_no_state: dtw        = 0
whisper_init_with_params_no_state: devices    = 0
whisper_init_with_params_no_state: backends   = 0
whisper_model_load: loading model
whisper_model_load: n_vocab       = 51865
whisper_model_load: n_audio_ctx   = 1500
whisper_model_load: n_audio_state = 384
whisper_model_load: n_audio_head  = 6
whisper_model_load: n_audio_layer = 4
whisper_model_load: n_text_ctx    = 448
whisper_model_load: n_text_state  = 384
whisper_model_load: n_text_head   = 6
whisper_model_load: n_text_layer  = 4
whisper_model_load: n_mels        = 80
whisper_model_load: ftype         = 1
whisper_model_load: qntvr         = 0
whisper_model_load: type          = 1 (tiny)
whisper_model_load: adding 1608 extra tokens
whisper_model_load: n_langs       = 99
SIGSEGV: segmentation violation
PC=0x7fd0ceb20cf0 m=7 sigcode=1 addr=0x78
signal arrived during cgo execution

goroutine 66 gp=0xc000500380 m=7 mp=0xc0004fe008 [syscall]:
runtime.cgocall(0x870910, 0xc000094e60)
        runtime/cgocall.go:167 +0x4b fp=0xc000094e38 sp=0xc000094e00 pc=0x46f0eb
main._Cfunc_w_init(0x7fd06c000cc0, 0x1)
        _cgo_gotypes.go:107 +0x47 fp=0xc000094e60 sp=0xc000094e38 pc=0x8087c7
main.whisperInit({0x7ffdc1148b6a?, 0x3?}, 0x1)
        github.com/jech/galene-stt/whisper.go:64 +0x71 fp=0xc000094ec0 sp=0xc000094e60 pc=0x808b11
main.main.func2(0xc000256260)
        github.com/jech/galene-stt/galene-stt.go:164 +0x92 fp=0xc000094fc8 sp=0xc000094ec0 pc=0x805732
main.main.gowrap3()
        github.com/jech/galene-stt/galene-stt.go:185 +0x24 fp=0xc000094fe0 sp=0xc000094fc8 pc=0x805664
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000094fe8 sp=0xc000094fe0 pc=0x4798a1
created by main.main in goroutine 1
        github.com/jech/galene-stt/galene-stt.go:161 +0xcac

goroutine 1 gp=0xc000002380 m=nil [select]:
runtime.gopark(0xc00005bdd8?, 0x2?, 0x80?, 0x78?, 0xc00005bcdc?)
        runtime/proc.go:435 +0xce fp=0xc00005bb30 sp=0xc00005bb10 pc=0x47200e
runtime.selectgo(0xc00005bdd8, 0xc00005bcd8, 0x2?, 0x0, 0x29?, 0x1)
        runtime/select.go:351 +0x837 fp=0xc00005bc68 sp=0xc00005bb30 pc=0x4517f7
main.main()
        github.com/jech/galene-stt/galene-stt.go:192 +0xd7e fp=0xc00005bf50 sp=0xc00005bc68 pc=0x804dde
runtime.main()
        runtime/proc.go:283 +0x28b fp=0xc00005bfe0 sp=0xc00005bf50 pc=0x43f3eb
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00005bfe8 sp=0xc00005bfe0 pc=0x4798a1

goroutine 2 gp=0xc000002e00 m=nil [force gc (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000092fa8 sp=0xc000092f88 pc=0x47200e
runtime.goparkunlock(...)
        runtime/proc.go:441
runtime.forcegchelper()
        runtime/proc.go:348 +0xb3 fp=0xc000092fe0 sp=0xc000092fa8 pc=0x43f733
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000092fe8 sp=0xc000092fe0 pc=0x4798a1
created by runtime.init.7 in goroutine 1
        runtime/proc.go:336 +0x1a

goroutine 3 gp=0xc000003340 m=nil [GC sweep wait]:
runtime.gopark(0x1?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000093780 sp=0xc000093760 pc=0x47200e
runtime.goparkunlock(...)
        runtime/proc.go:441
runtime.bgsweep(0xc000044100)
        runtime/mgcsweep.go:316 +0xdf fp=0xc0000937c8 sp=0xc000093780 pc=0x42a2df
runtime.gcenable.gowrap1()
        runtime/mgc.go:204 +0x25 fp=0xc0000937e0 sp=0xc0000937c8 pc=0x41e765
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000937e8 sp=0xc0000937e0 pc=0x4798a1
created by runtime.gcenable in goroutine 1
        runtime/mgc.go:204 +0x66

goroutine 4 gp=0xc000003500 m=nil [GC scavenge wait]:
runtime.gopark(0x10000?, 0xa247c8?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000093f78 sp=0xc000093f58 pc=0x47200e
runtime.goparkunlock(...)
        runtime/proc.go:441
runtime.(*scavengerState).park(0xd6d3a0)
        runtime/mgcscavenge.go:425 +0x49 fp=0xc000093fa8 sp=0xc000093f78 pc=0x427d49
runtime.bgscavenge(0xc000044100)
        runtime/mgcscavenge.go:658 +0x59 fp=0xc000093fc8 sp=0xc000093fa8 pc=0x4282d9
runtime.gcenable.gowrap2()
        runtime/mgc.go:205 +0x25 fp=0xc000093fe0 sp=0xc000093fc8 pc=0x41e705
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000093fe8 sp=0xc000093fe0 pc=0x4798a1
created by runtime.gcenable in goroutine 1
        runtime/mgc.go:205 +0xa5

goroutine 5 gp=0xc000003dc0 m=nil [finalizer wait]:
runtime.gopark(0x1b8?, 0xc000002380?, 0x1?, 0x23?, 0xc000092688?)
        runtime/proc.go:435 +0xce fp=0xc000092630 sp=0xc000092610 pc=0x47200e
runtime.runfinq()
        runtime/mfinal.go:196 +0x107 fp=0xc0000927e0 sp=0xc000092630 pc=0x41d727
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000927e8 sp=0xc0000927e0 pc=0x4798a1
created by runtime.createfing in goroutine 1
        runtime/mfinal.go:166 +0x3d

goroutine 6 gp=0xc0001a2000 m=nil [chan receive]:
runtime.gopark(0xc0000fe280?, 0xc000522018?, 0x60?, 0x47?, 0x545448?)
        runtime/proc.go:435 +0xce fp=0xc000094718 sp=0xc0000946f8 pc=0x47200e
runtime.chanrecv(0xc000028310, 0x0, 0x1)
        runtime/chan.go:664 +0x445 fp=0xc000094790 sp=0xc000094718 pc=0x40ff85
runtime.chanrecv1(0x0?, 0x0?)
        runtime/chan.go:506 +0x12 fp=0xc0000947b8 sp=0xc000094790 pc=0x40fb12
runtime.unique_runtime_registerUniqueMapCleanup.func2(...)
        runtime/mgc.go:1797
runtime.unique_runtime_registerUniqueMapCleanup.gowrap1()
        runtime/mgc.go:1800 +0x2f fp=0xc0000947e0 sp=0xc0000947b8 pc=0x4218af
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000947e8 sp=0xc0000947e0 pc=0x4798a1
created by unique.runtime_registerUniqueMapCleanup in goroutine 1
        runtime/mgc.go:1795 +0x79

goroutine 16 gp=0xc0001a21c0 m=nil [IO wait]:
runtime.gopark(0x97f77e?, 0x1c?, 0x9a?, 0xf7?, 0xb?)
        runtime/proc.go:435 +0xce fp=0xc0000a55a0 sp=0xc0000a5580 pc=0x47200e
runtime.netpollblock(0x48b8b8?, 0x40d3e6?, 0x0?)
        runtime/netpoll.go:575 +0xf7 fp=0xc0000a55d8 sp=0xc0000a55a0 pc=0x437e57
internal/poll.runtime_pollWait(0x7fd0ce4d7768, 0x72)
        runtime/netpoll.go:351 +0x85 fp=0xc0000a55f8 sp=0xc0000a55d8 pc=0x471225
internal/poll.(*pollDesc).wait(0xc0003c2000?, 0xc00023ec00?, 0x0)
        internal/poll/fd_poll_runtime.go:84 +0x27 fp=0xc0000a5620 sp=0xc0000a55f8 pc=0x4c3a67
internal/poll.(*pollDesc).waitRead(...)
        internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0xc0003c2000, {0xc00023ec00, 0xc00, 0xc00})
        internal/poll/fd_unix.go:165 +0x27a fp=0xc0000a56b8 sp=0xc0000a5620 pc=0x4c45ba
net.(*netFD).Read(0xc0003c2000, {0xc00023ec00?, 0x41eaf6?, 0xd90060?})
        net/fd_posix.go:55 +0x25 fp=0xc0000a5700 sp=0xc0000a56b8 pc=0x559a85
net.(*conn).Read(0xc000206090, {0xc00023ec00?, 0x7fd0ce4a2ad8?, 0x7fd0ce8915c0?})
        net/net.go:194 +0x45 fp=0xc0000a5748 sp=0xc0000a5700 pc=0x565085
crypto/tls.(*atLeastReader).Read(0xc000590018, {0xc00023ec00?, 0x9731fc?, 0x6?})
        crypto/tls/conn.go:809 +0x3b fp=0xc0000a5790 sp=0xc0000a5748 pc=0x5be75b
bytes.(*Buffer).ReadFrom(0xc0000d49b8, {0xa28e00, 0xc000590018})
        bytes/buffer.go:211 +0x98 fp=0xc0000a57e8 sp=0xc0000a5790 pc=0x4b3cb8
crypto/tls.(*Conn).readFromUntil(0xc0000d4708, {0xa29fc0, 0xc000206090}, 0x43b294?)
        crypto/tls/conn.go:831 +0xde fp=0xc0000a5820 sp=0xc0000a57e8 pc=0x5be93e
crypto/tls.(*Conn).readRecordOrCCS(0xc0000d4708, 0x0)
        crypto/tls/conn.go:629 +0x3cf fp=0xc0000a5a98 sp=0xc0000a5820 pc=0x5bba4f
crypto/tls.(*Conn).readRecord(...)
        crypto/tls/conn.go:591
crypto/tls.(*Conn).Read(0xc0000d4708, {0xc0001f1000, 0x1000, 0x801010000000003?})
        crypto/tls/conn.go:1385 +0x145 fp=0xc0000a5b00 sp=0xc0000a5a98 pc=0x5c2225
bufio.(*Reader).fill(0xc0002786c0)
        bufio/bufio.go:113 +0x103 fp=0xc0000a5b38 sp=0xc0000a5b00 pc=0x5f7783
bufio.(*Reader).Peek(0xc0002786c0, 0x2)
        bufio/bufio.go:152 +0x53 fp=0xc0000a5b58 sp=0xc0000a5b38 pc=0x5f78b3
github.com/gorilla/websocket.(*Conn).read(0xc00025e420, 0x0?)
        github.com/gorilla/websocket@v1.5.0/conn.go:371 +0x25 fp=0xc0000a5ba8 sp=0xc0000a5b58 pc=0x6888a5
github.com/gorilla/websocket.(*Conn).advanceFrame(0xc00025e420)
        github.com/gorilla/websocket@v1.5.0/conn.go:809 +0x6d fp=0xc0000a5c88 sp=0xc0000a5ba8 pc=0x68a58d
github.com/gorilla/websocket.(*Conn).NextReader(0xc00025e420)
        github.com/gorilla/websocket@v1.5.0/conn.go:1009 +0xad fp=0xc0000a5cc0 sp=0xc0000a5c88 pc=0x68b46d
github.com/gorilla/websocket.(*Conn).ReadJSON(0xc0000f8378?, {0x8a09c0, 0xc00019e160})
        github.com/gorilla/websocket@v1.5.0/json.go:50 +0x25 fp=0xc0000a5d08 sp=0xc0000a5cc0 pc=0x68bda5
github.com/jech/gclient.(*Client).readerLoop(0xc0000f8360)
        github.com/jech/gclient@v0.0.0-20250530115456-e8edc33fd3d8/gclient.go:482 +0x114 fp=0xc0000a5fc8 sp=0xc0000a5d08 pc=0x8009d4
github.com/jech/gclient.(*Client).Connect.gowrap2()
        github.com/jech/gclient@v0.0.0-20250530115456-e8edc33fd3d8/gclient.go:369 +0x25 fp=0xc0000a5fe0 sp=0xc0000a5fc8 pc=0x8002e5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a5fe8 sp=0xc0000a5fe0 pc=0x4798a1
created by github.com/jech/gclient.(*Client).Connect in goroutine 1
        github.com/jech/gclient@v0.0.0-20250530115456-e8edc33fd3d8/gclient.go:369 +0x42c

goroutine 67 gp=0xc0001a2380 m=nil [select, locked to thread]:
runtime.gopark(0xc000444fa8?, 0x2?, 0x0?, 0x0?, 0xc000444f94?)
        runtime/proc.go:435 +0xce fp=0xc000444e20 sp=0xc000444e00 pc=0x47200e
runtime.selectgo(0xc000444fa8, 0xc000444f90, 0x0?, 0x0, 0x0?, 0x1)
        runtime/select.go:351 +0x837 fp=0xc000444f58 sp=0xc000444e20 pc=0x4517f7
runtime.ensureSigM.func1()
        runtime/signal_unix.go:1085 +0x192 fp=0xc000444fe0 sp=0xc000444f58 pc=0x46cdd2
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000444fe8 sp=0xc000444fe0 pc=0x4798a1
created by runtime.ensureSigM in goroutine 1
        runtime/signal_unix.go:1068 +0xc8

goroutine 13 gp=0xc0001a2540 m=nil [IO wait]:
runtime.gopark(0xc0003c5800?, 0x7fffde007fffdd?, 0xeb?, 0xff?, 0xb?)
        runtime/proc.go:435 +0xce fp=0xc000181738 sp=0xc000181718 pc=0x47200e
runtime.netpollblock(0x48b8b8?, 0x40d3e6?, 0x0?)
        runtime/netpoll.go:575 +0xf7 fp=0xc000181770 sp=0xc000181738 pc=0x437e57
internal/poll.runtime_pollWait(0x7fd0ce4d7880, 0x72)
        runtime/netpoll.go:351 +0x85 fp=0xc000181790 sp=0xc000181770 pc=0x471225
internal/poll.(*pollDesc).wait(0xc000062980?, 0xc00023e000?, 0x0)
        internal/poll/fd_poll_runtime.go:84 +0x27 fp=0xc0001817b8 sp=0xc000181790 pc=0x4c3a67
internal/poll.(*pollDesc).waitRead(...)
        internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0xc000062980, {0xc00023e000, 0xc00, 0xc00})
        internal/poll/fd_unix.go:165 +0x27a fp=0xc000181850 sp=0xc0001817b8 pc=0x4c45ba
net.(*netFD).Read(0xc000062980, {0xc00023e000?, 0xc00023e03a?, 0x5?})
        net/fd_posix.go:55 +0x25 fp=0xc000181898 sp=0xc000181850 pc=0x559a85
net.(*conn).Read(0xc000206000, {0xc00023e000?, 0x7fd0ce4817c8?, 0x7fd0ce8915c0?})
        net/net.go:194 +0x45 fp=0xc0001818e0 sp=0xc000181898 pc=0x565085
crypto/tls.(*atLeastReader).Read(0xc000228078, {0xc00023e000?, 0xbc1?, 0x936660?})
        crypto/tls/conn.go:809 +0x3b fp=0xc000181928 sp=0xc0001818e0 pc=0x5be75b
bytes.(*Buffer).ReadFrom(0xc00020a2b8, {0xa28e00, 0xc000228078})
        bytes/buffer.go:211 +0x98 fp=0xc000181980 sp=0xc000181928 pc=0x4b3cb8
crypto/tls.(*Conn).readFromUntil(0xc00020a008, {0xa29fc0, 0xc000206000}, 0x43b294?)
        crypto/tls/conn.go:831 +0xde fp=0xc0001819b8 sp=0xc000181980 pc=0x5be93e
crypto/tls.(*Conn).readRecordOrCCS(0xc00020a008, 0x0)
        crypto/tls/conn.go:629 +0x3cf fp=0xc000181c30 sp=0xc0001819b8 pc=0x5bba4f
crypto/tls.(*Conn).readRecord(...)
        crypto/tls/conn.go:591
crypto/tls.(*Conn).Read(0xc00020a008, {0xc0001f0000, 0x1000, 0xc0001a21c0?})
        crypto/tls/conn.go:1385 +0x145 fp=0xc000181c98 sp=0xc000181c30 pc=0x5c2225
bufio.(*Reader).Read(0xc000202660, {0xc000166e40, 0x9, 0xd0fe60?})
        bufio/bufio.go:245 +0x197 fp=0xc000181cd0 sp=0xc000181c98 pc=0x5f7cb7
io.ReadAtLeast({0xa29180, 0xc000202660}, {0xc000166e40, 0x9, 0x9}, 0x9)
        io/io.go:335 +0x91 fp=0xc000181d18 sp=0xc000181cd0 pc=0x4ae2b1
io.ReadFull(...)
        io/io.go:354
net/http.http2readFrameHeader({0xc000166e40, 0x9, 0x248120?}, {0xa29180?, 0xc000202660?})
        net/http/h2_bundle.go:1805 +0x65 fp=0xc000181d68 sp=0xc000181d18 pc=0x628d85
net/http.(*http2Framer).ReadFrame(0xc000166e00)
        net/http/h2_bundle.go:2072 +0x7d fp=0xc000181e10 sp=0xc000181d68 pc=0x6293fd
net/http.(*http2clientConnReadLoop).run(0xc000181fa8)
        net/http/h2_bundle.go:9933 +0xda fp=0xc000181f60 sp=0xc000181e10 pc=0x63b2da
net/http.(*http2ClientConn).readLoop(0xc000102c40)
        net/http/h2_bundle.go:9812 +0x79 fp=0xc000181fc8 sp=0xc000181f60 pc=0x63a6f9
net/http.(*http2Transport).newClientConn.gowrap1()
        net/http/h2_bundle.go:8334 +0x25 fp=0xc000181fe0 sp=0xc000181fc8 pc=0x6336a5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000181fe8 sp=0xc000181fe0 pc=0x4798a1
created by net/http.(*http2Transport).newClientConn in goroutine 12
        net/http/h2_bundle.go:8334 +0xde5

goroutine 20 gp=0xc0002556c0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00008e738 sp=0xc00008e718 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc00008e7c8 sp=0xc00008e738 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00008e7e0 sp=0xc00008e7c8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00008e7e8 sp=0xc00008e7e0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 21 gp=0xc000255880 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00008ef38 sp=0xc00008ef18 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc00008efc8 sp=0xc00008ef38 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00008efe0 sp=0xc00008efc8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00008efe8 sp=0xc00008efe0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 22 gp=0xc000255a40 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00008f738 sp=0xc00008f718 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc00008f7c8 sp=0xc00008f738 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00008f7e0 sp=0xc00008f7c8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00008f7e8 sp=0xc00008f7e0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 23 gp=0xc000255c00 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00008ff38 sp=0xc00008ff18 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc00008ffc8 sp=0xc00008ff38 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00008ffe0 sp=0xc00008ffc8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00008ffe8 sp=0xc00008ffe0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 24 gp=0xc000255dc0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000090738 sp=0xc000090718 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc0000907c8 sp=0xc000090738 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0000907e0 sp=0xc0000907c8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000907e8 sp=0xc0000907e0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 25 gp=0xc00043e000 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000090f38 sp=0xc000090f18 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc000090fc8 sp=0xc000090f38 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc000090fe0 sp=0xc000090fc8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000090fe8 sp=0xc000090fe0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 26 gp=0xc00043e1c0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000091738 sp=0xc000091718 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc0000917c8 sp=0xc000091738 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0000917e0 sp=0xc0000917c8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000917e8 sp=0xc0000917e0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 27 gp=0xc00043e380 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000091f38 sp=0xc000091f18 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc000091fc8 sp=0xc000091f38 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc000091fe0 sp=0xc000091fc8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000091fe8 sp=0xc000091fe0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 28 gp=0xc00043e540 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000448738 sp=0xc000448718 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc0004487c8 sp=0xc000448738 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0004487e0 sp=0xc0004487c8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0004487e8 sp=0xc0004487e0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 29 gp=0xc00043e700 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000448f38 sp=0xc000448f18 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc000448fc8 sp=0xc000448f38 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc000448fe0 sp=0xc000448fc8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000448fe8 sp=0xc000448fe0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 30 gp=0xc00043e8c0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000449738 sp=0xc000449718 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc0004497c8 sp=0xc000449738 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0004497e0 sp=0xc0004497c8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0004497e8 sp=0xc0004497e0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 31 gp=0xc00043ea80 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000449f38 sp=0xc000449f18 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc000449fc8 sp=0xc000449f38 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc000449fe0 sp=0xc000449fc8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000449fe8 sp=0xc000449fe0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 32 gp=0xc00043ec40 m=nil [GC worker (idle)]:
runtime.gopark(0x8cd501034c3b?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00044a738 sp=0xc00044a718 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc00044a7c8 sp=0xc00044a738 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00044a7e0 sp=0xc00044a7c8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00044a7e8 sp=0xc00044a7e0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 33 gp=0xc00043ee00 m=nil [GC worker (idle)]:
runtime.gopark(0x8cd50102fac0?, 0x1?, 0xf6?, 0xd4?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00044af38 sp=0xc00044af18 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc00044afc8 sp=0xc00044af38 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00044afe0 sp=0xc00044afc8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00044afe8 sp=0xc00044afe0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 34 gp=0xc00043efc0 m=nil [GC worker (idle)]:
runtime.gopark(0x8cd50101b8b3?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00044b738 sp=0xc00044b718 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc00044b7c8 sp=0xc00044b738 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00044b7e0 sp=0xc00044b7c8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00044b7e8 sp=0xc00044b7e0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 35 gp=0xc00043f180 m=nil [GC worker (idle)]:
runtime.gopark(0x8cd50101b722?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00044bf38 sp=0xc00044bf18 pc=0x47200e
runtime.gcBgMarkWorker(0xc000217880)
        runtime/mgc.go:1423 +0xe9 fp=0xc00044bfc8 sp=0xc00044bf38 pc=0x420bc9
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00044bfe0 sp=0xc00044bfc8 pc=0x420aa5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00044bfe8 sp=0xc00044bfe0 pc=0x4798a1
created by runtime.gcBgMarkStartWorkers in goroutine 18
        runtime/mgc.go:1339 +0x105

goroutine 68 gp=0xc000500540 m=8 mp=0xc0004fe808 [syscall]:
runtime.notetsleepg(0xd8f5e0, 0xffffffffffffffff)
        runtime/lock_futex.go:123 +0x29 fp=0xc000445fa0 sp=0xc000445f78 pc=0x415289
os/signal.signal_recv()
        runtime/sigqueue.go:152 +0x29 fp=0xc000445fc0 sp=0xc000445fa0 pc=0x473ee9
os/signal.loop()
        os/signal/signal_unix.go:23 +0x13 fp=0xc000445fe0 sp=0xc000445fc0 pc=0x6658d3
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000445fe8 sp=0xc000445fe0 pc=0x4798a1
created by os/signal.Notify.func1.1 in goroutine 1
        os/signal/signal.go:152 +0x1f

rax    0x0
rbx    0x0
rcx    0x0
rdx    0x0
rdi    0x0
rsi    0x0
rbp    0x7fd0858fa7b0
rsp    0x7fd0858fa748
r8     0x0
r9     0x0
r10    0x0
r11    0x0
r12    0x0
r13    0x7fd0858fa8d0
r14    0x0
r15    0x7fd06c002ee8
rip    0x7fd0ceb20cf0
rflags 0x10246
cs     0x33
fs     0x0
gs     0x0
```
