From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 4.12 -> 4.16
Date: Sat, 07 Mar 2026 13:24:24 +0000
Message-ID: <495833.c4016522531@nixpkgs.nixlore.dev>
In-Reply-To: <495833@nixpkgs.nixlore.dev>
References: <495833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495833#issuecomment-4016522531
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495833`
Commit: `436056af01c5d7d5bb3112b4ee3c96d23e5657f1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- seaweedfs

---
### `aarch64-linux`

  :x: 1 package failed to build:

- seaweedfs

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- seaweedfs

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- seaweedfs

---

Error logs: `x86_64-linux`

seaweedfs
<pre>internal/syscall/unix.Waitid(0xc000a0e660?, 0x4e5782?, 0xec1c80?, 0xe955a0?, 0xc000a0e6a0?)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/internal/syscall/unix/waitid_linux.go:18 +0x39
os.(*Process).pidfdWait.func1(...)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/os/pidfd_linux.go:109
os.ignoringEINTR(...)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/os/file_posix.go:256
os.(*Process).pidfdWait(0xc0006a6440)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/os/pidfd_linux.go:108 +0x1a9
os.(*Process).wait(0x135cde0?)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/os/exec_unix.go:25 +0x1a
os.(*Process).Wait(...)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/os/exec.go:340
os/exec.(*Cmd).Wait(0xc000208d80)
	/nix/store/pz4pxhmlqd3q72crp2sx90k85gf2rqyp-go-1.25.7/share/go/src/os/exec/exec.go:922 +0x45
github.com/seaweedfs/seaweedfs/test/volume_server/framework.stopProcess.func1()
	/build/source/test/volume_server/framework/cluster.go:255 +0x25
created by github.com/seaweedfs/seaweedfs/test/volume_server/framework.stopProcess in goroutine 804
	/build/source/test/volume_server/framework/cluster.go:254 +0xaa
FAIL	github.com/seaweedfs/seaweedfs/test/volume_server/grpc	600.015s
FAIL</pre>

---

Error logs: `aarch64-linux`

seaweedfs
<pre>internal/poll.(*pollDesc).waitRead(...)
        /nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0x4000a44e80, {0x4000640000, 0x1000, 0x1000})
        /nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/internal/poll/fd_unix.go:165 +0x1e0
net.(*netFD).Read(0x4000a44e80, {0x4000640000?, 0x80?, 0x8?})
        /nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/net/fd_posix.go:68 +0x28
net.(*conn).Read(0x40004bc778, {0x4000640000?, 0x0?, 0x40006e9d28?})
        /nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/net/net.go:196 +0x34
net/http.(*persistConn).Read(0x4000a89e60, {0x4000640000?, 0xe4bf78?, 0x167c5a0?})
        /nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/net/http/transport.go:2125 +0x48
bufio.(*Reader).fill(0x4000901740)
        /nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/bufio/bufio.go:113 +0xe0
bufio.(*Reader).Peek(0x4000901740, 0x1)
        /nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/bufio/bufio.go:152 +0x58
net/http.(*persistConn).readLoop(0x4000a89e60)
        /nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/net/http/transport.go:2278 +0x110
created by net/http.(*Transport).dialConn in goroutine 1760
        /nix/store/2i6kcj0f0xirrblpl43k2yr673bhf2c5-go-1.25.7/share/go/src/net/http/transport.go:1947 +0x111c
FAIL    github.com/seaweedfs/seaweedfs/test/volume_server/grpc  600.036s
FAIL</pre>

---

Error logs: `x86_64-darwin`

seaweedfs
<pre>I0307 13:09:26.378982 webdav.go:106 wait to connect to filer 91.224.148.58:53820.53821 grpc address 91.224.148.58:53821
I0307 13:09:26.379075 s3.go:267 wait to connect to filers [91.224.148.58:53820] grpc address
I0307 13:09:27.381525 grpc_client_server.go:132 Creating new gRPC connection to 91.224.148.58:53821
I0307 13:09:27.382264 grpc_client_server.go:145 New gRPC connection established to 91.224.148.58:53821 (version 484314912500784722)
I0307 13:09:27.382361 grpc_client_server.go:128 gRPC cache hit for 91.224.148.58:53821 (version 484314912500784722)
I0307 13:09:27.603235 grpc_client_server.go:128 gRPC cache hit for 91.224.148.58:53817 (version 8024465561677526758)
I0307 13:09:27.604213 volume_grpc_client_to_master.go:44 checkWithMaster 91.224.148.58:53816: get master 91.224.148.58:53816 configuration: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: read tcp 91.224.148.58:53830-&gt;91.224.148.58:53817: use of closed network connection&quot;
I0307 13:09:29.396449 grpc_client_server.go:128 gRPC cache hit for 91.224.148.58:53817 (version 8024465561677526758)
I0307 13:09:29.397231 volume_grpc_client_to_master.go:44 checkWithMaster 91.224.148.58:53816: get master 91.224.148.58:53816 configuration: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: read tcp 91.224.148.58:53830-&gt;91.224.148.58:53817: use of closed network connection&quot;
W0307 13:09:30.708833 mini.go:951 Health check for Iceberg failed (service may still be functional, retries may succeed)
I0307 13:09:31.018528 grpc_client_server.go:128 gRPC cache hit for 91.224.148.58:53817 (version 8024465561677526758)
I0307 13:09:31.189500 grpc_client_server.go:128 gRPC cache hit for 91.224.148.58:53817 (version 8024465561677526758)
I0307 13:09:31.189895 volume_grpc_client_to_master.go:44 checkWithMaster 91.224.148.58:53816: get master 91.224.148.58:53816 configuration: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: read tcp 91.224.148.58:53830-&gt;91.224.148.58:53817: use of closed network connection&quot;
I0307 13:09:32.982049 grpc_client_server.go:128 gRPC cache hit for 91.224.148.58:53817 (version 8024465561677526758)
I0307 13:09:32.982422 volume_grpc_client_to_master.go:44 checkWithMaster 91.224.148.58:53816: get master 91.224.148.58:53816 configuration: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: read tcp 91.224.148.58:53830-&gt;91.224.148.58:53817: use of closed network connection&quot;
--- FAIL: TestLakekeeperTableBucketIntegration (31.03s)
    lakekeeper_test.go:80: S3 API failed to become ready
FAIL
FAIL    github.com/seaweedfs/seaweedfs/test/s3tables/lakekeeper 66.182s
FAIL</pre>

---

Error logs: `aarch64-darwin`

seaweedfs
<pre>golang.org/x/net/http2.(*Framer).ReadFrameHeader(0x1400047c000)
        /nix/var/nix/builds/nix-35090-2070754029/source/vendor/golang.org/x/net/http2/frame.go:505 +0x60
google.golang.org/grpc/internal/transport.(*framer).readFrame(0x140008d8680)
        /nix/var/nix/builds/nix-35090-2070754029/source/vendor/google.golang.org/grpc/internal/transport/http_util.go:480 +0x44
google.golang.org/grpc/internal/transport.(*http2Client).reader(0x14000866008, 0x140001a00e0)
        /nix/var/nix/builds/nix-35090-2070754029/source/vendor/google.golang.org/grpc/internal/transport/http2_client.go:1658 +0x14c
created by google.golang.org/grpc/internal/transport.NewHTTP2Client in goroutine 1795
        /nix/var/nix/builds/nix-35090-2070754029/source/vendor/google.golang.org/grpc/internal/transport/http2_client.go:411 +0x1488

goroutine 1812 [select]:
google.golang.org/grpc/internal/transport.(*controlBuffer).get(0x140004aedc0, 0x1)
        /nix/var/nix/builds/nix-35090-2070754029/source/vendor/google.golang.org/grpc/internal/transport/controlbuf.go:425 +0x138
google.golang.org/grpc/internal/transport.(*loopyWriter).run(0x140005aadc0)
        /nix/var/nix/builds/nix-35090-2070754029/source/vendor/google.golang.org/grpc/internal/transport/controlbuf.go:602 +0x6c
google.golang.org/grpc/internal/transport.NewHTTP2Client.func6()
        /nix/var/nix/builds/nix-35090-2070754029/source/vendor/google.golang.org/grpc/internal/transport/http2_client.go:469 +0xac
created by google.golang.org/grpc/internal/transport.NewHTTP2Client in goroutine 1795
        /nix/var/nix/builds/nix-35090-2070754029/source/vendor/google.golang.org/grpc/internal/transport/http2_client.go:467 +0x1904
FAIL    github.com/seaweedfs/seaweedfs/test/volume_server/grpc  600.279s
FAIL</pre>
