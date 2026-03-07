From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 4.12 -> 4.16
Date: Sat, 07 Mar 2026 13:15:05 +0000
Message-ID: <495833.c4016505531@nixpkgs.nixlore.dev>
In-Reply-To: <495833@nixpkgs.nixlore.dev>
References: <495833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495833#issuecomment-4016505531
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495833`
Commit: [`436056af01c5d7d5bb3112b4ee3c96d23e5657f1`](https://github.com/NixOS/nixpkgs/commit/436056af01c5d7d5bb3112b4ee3c96d23e5657f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/436056af01c5d7d5bb3112b4ee3c96d23e5657f1..pull/495833/head))
Merge: [`93dd5d3ed6a055de93e4e46f8f2a9fe4873b9d06`](https://github.com/NixOS/nixpkgs/commit/93dd5d3ed6a055de93e4e46f8f2a9fe4873b9d06)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/22799116210

---
### `x86_64-linux`

  :x: 1 package failed to build:

- seaweedfs

---

Error logs: `x86_64-linux`

seaweedfs
<pre>net/http.(*persistConn).Read(0xc0007b0b40, {0xc000031000?, 0x799be5?, 0x134f3c0?})
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/net/http/transport.go:2125 +0x47
bufio.(*Reader).fill(0xc000781440)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/bufio/bufio.go:113 +0x103
bufio.(*Reader).Peek(0xc000781440, 0x1)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/bufio/bufio.go:152 +0x53
net/http.(*persistConn).readLoop(0xc0007b0b40)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/net/http/transport.go:2278 +0x172
created by net/http.(*Transport).dialConn in goroutine 1694
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/net/http/transport.go:1947 +0x174f

goroutine 1750 [sleep]:
time.Sleep(0xee6b280)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/runtime/time.go:363 +0x165
github.com/seaweedfs/seaweedfs/test/volume_server/grpc_test.TestVolumeMoveHandlesInFlightWrites.func1()
	/build/source/test/volume_server/grpc/move_tail_timestamp_test.go:237 +0xde
created by github.com/seaweedfs/seaweedfs/test/volume_server/grpc_test.TestVolumeMoveHandlesInFlightWrites in goroutine 1691
	/build/source/test/volume_server/grpc/move_tail_timestamp_test.go:217 +0x825
FAIL	github.com/seaweedfs/seaweedfs/test/volume_server/grpc	600.016s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- seaweedfs

---

Error logs: `aarch64-linux`

seaweedfs
<pre>net/http.(*persistConn).writeLoop(0x4000796480)
	/nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/net/http/transport.go:2600 +0x94
created by net/http.(*Transport).dialConn in goroutine 1726
	/nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/net/http/transport.go:1948 +0x1164

goroutine 1730 [chan receive]:
google.golang.org/grpc/internal/grpcsync.(*CallbackSerializer).run(0x40009252a0, {0xe59ae0, 0x40005a0d70})
	/build/source/vendor/google.golang.org/grpc/internal/grpcsync/callback_serializer.go:88 +0xcc
created by google.golang.org/grpc/internal/grpcsync.NewCallbackSerializer in goroutine 1704
	/build/source/vendor/google.golang.org/grpc/internal/grpcsync/callback_serializer.go:52 +0x10c

goroutine 1733 [sleep]:
time.Sleep(0xee6b280)
	/nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/runtime/time.go:363 +0x150
github.com/seaweedfs/seaweedfs/test/volume_server/grpc_test.TestVolumeMoveHandlesInFlightWrites.func1()
	/build/source/test/volume_server/grpc/move_tail_timestamp_test.go:237 +0xa8
created by github.com/seaweedfs/seaweedfs/test/volume_server/grpc_test.TestVolumeMoveHandlesInFlightWrites in goroutine 1704
	/build/source/test/volume_server/grpc/move_tail_timestamp_test.go:217 +0x644
FAIL	github.com/seaweedfs/seaweedfs/test/volume_server/grpc	600.015s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- seaweedfs

---

Error logs: `x86_64-darwin`

seaweedfs
<pre>internal/poll.(*pollDesc).waitRead(...)
	/nix/store/8yk4r9kmb00ra1r22cxvdwghr8v987nf-go-1.25.7/share/go/src/internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0xc0001cb780, {0xc00061d000, 0x1000, 0x1000})
	/nix/store/8yk4r9kmb00ra1r22cxvdwghr8v987nf-go-1.25.7/share/go/src/internal/poll/fd_unix.go:165 +0x279
net.(*netFD).Read(0xc0001cb780, {0xc00061d000?, 0x104f8a574?, 0x0?})
	/nix/store/8yk4r9kmb00ra1r22cxvdwghr8v987nf-go-1.25.7/share/go/src/net/fd_posix.go:68 +0x25
net.(*conn).Read(0xc00040e798, {0xc00061d000?, 0x104f8a365?, 0xc000470540?})
	/nix/store/8yk4r9kmb00ra1r22cxvdwghr8v987nf-go-1.25.7/share/go/src/net/net.go:196 +0x45
net/http.(*persistConn).Read(0xc000545e60, {0xc00061d000?, 0x1053128c5?, 0x105ed93c8?})
	/nix/store/8yk4r9kmb00ra1r22cxvdwghr8v987nf-go-1.25.7/share/go/src/net/http/transport.go:2125 +0x47
bufio.(*Reader).fill(0xc0007dc480)
	/nix/store/8yk4r9kmb00ra1r22cxvdwghr8v987nf-go-1.25.7/share/go/src/bufio/bufio.go:113 +0x103
bufio.(*Reader).Peek(0xc0007dc480, 0x1)
	/nix/store/8yk4r9kmb00ra1r22cxvdwghr8v987nf-go-1.25.7/share/go/src/bufio/bufio.go:152 +0x53
net/http.(*persistConn).readLoop(0xc000545e60)
	/nix/store/8yk4r9kmb00ra1r22cxvdwghr8v987nf-go-1.25.7/share/go/src/net/http/transport.go:2278 +0x172
created by net/http.(*Transport).dialConn in goroutine 2008
	/nix/store/8yk4r9kmb00ra1r22cxvdwghr8v987nf-go-1.25.7/share/go/src/net/http/transport.go:1947 +0x174f
FAIL	github.com/seaweedfs/seaweedfs/test/volume_server/grpc	601.499s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- seaweedfs

---

Error logs: `aarch64-darwin`

seaweedfs
<pre>syscall.Wait4(0x14000851f08?, 0x14000851ed4, 0x14000851ef0?, 0x0?)
	/nix/store/hj3rkkp4azj65qvalnbl6ax0sgrfgmgh-go-1.25.7/share/go/src/syscall/syscall_bsd.go:144 +0x28
os.(*Process).pidWait.func1(...)
	/nix/store/hj3rkkp4azj65qvalnbl6ax0sgrfgmgh-go-1.25.7/share/go/src/os/exec_unix.go:64
os.ignoringEINTR2[...](...)
	/nix/store/hj3rkkp4azj65qvalnbl6ax0sgrfgmgh-go-1.25.7/share/go/src/os/file_posix.go:266
os.(*Process).pidWait(0x140005dea40)
	/nix/store/hj3rkkp4azj65qvalnbl6ax0sgrfgmgh-go-1.25.7/share/go/src/os/exec_unix.go:63 +0x9c
os.(*Process).wait(0x14000851f98?)
	/nix/store/hj3rkkp4azj65qvalnbl6ax0sgrfgmgh-go-1.25.7/share/go/src/os/exec_unix.go:28 +0x24
os.(*Process).Wait(...)
	/nix/store/hj3rkkp4azj65qvalnbl6ax0sgrfgmgh-go-1.25.7/share/go/src/os/exec.go:340
os/exec.(*Cmd).Wait(0x140000ea000)
	/nix/store/hj3rkkp4azj65qvalnbl6ax0sgrfgmgh-go-1.25.7/share/go/src/os/exec/exec.go:922 +0x38
github.com/seaweedfs/seaweedfs/test/volume_server/framework.stopProcess.func1()
	/nix/build/nix-3712-3729547008/source/test/volume_server/framework/cluster.go:255 +0x24
created by github.com/seaweedfs/seaweedfs/test/volume_server/framework.stopProcess in goroutine 1623
	/nix/build/nix-3712-3729547008/source/test/volume_server/framework/cluster.go:254 +0x98
FAIL	github.com/seaweedfs/seaweedfs/test/volume_server/grpc	600.054s
FAIL</pre>
