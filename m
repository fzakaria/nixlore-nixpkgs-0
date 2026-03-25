From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: Infinite Crash loop
Date: Wed, 25 Mar 2026 19:04:35 +0000
Message-ID: <502836.c4129045016@nixpkgs.nixlore.dev>
In-Reply-To: <502836@nixpkgs.nixlore.dev>
References: <502836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502836#issuecomment-4129045016
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been observed in at least two other server instances as well, I'm quite certain it's the same problem. The stacktrace is way too long; these are the last lines:
``` 
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: github.com/quic-go/quic-go.(*Conn).run(0x3a5e8c8abc08)
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         github.com/quic-go/quic-go@v0.56.0/connection.go:651 +0x425
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: created by github.com/quic-go/quic-go.(*baseServer).handleInitialImpl in goroutine 169
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         github.com/quic-go/quic-go@v0.56.0/server.go:862 +0x113b
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: goroutine 336 [chan send]:                                                                                                                                 Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: crypto/tls.(*Conn).quicWaitForSignal(0x3a5e8ce94e08)
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         crypto/tls/quic.go:519 +0xa5
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: crypto/tls.(*Conn).quicReadHandshakeBytes(0x3a5e8ce94e08, 0x4)
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         crypto/tls/quic.go:399 +0x3c                                                                                                                       Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: crypto/tls.(*Conn).readHandshakeBytes(0x48ec5a?, 0x34?)
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         crypto/tls/conn.go:1081 +0x27                                                                                                                      Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: crypto/tls.(*Conn).readHandshake(0x3a5e8ce94e08, {0x7f421839fa00, 0x3a5e8ca31400})
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         crypto/tls/conn.go:1095 +0x39
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: crypto/tls.(*serverHandshakeStateTLS13).readClientCertificate(0x3a5e8d63dc38)
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         crypto/tls/handshake_server_tls13.go:1045 +0x178
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: crypto/tls.(*serverHandshakeStateTLS13).handshake(0x3a5e8d63dc38)
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         crypto/tls/handshake_server_tls13.go:95 +0xb4
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: crypto/tls.(*Conn).serverHandshake(0x3a5e8ce94e08, {0x141e6c8, 0x3a5e8cf70a50})
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         crypto/tls/handshake_server.go:55 +0x1d1
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: crypto/tls.(*Conn).handshakeContext(0x3a5e8ce94e08, {0x141e690, 0x3a5e8d8aaff0})
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         crypto/tls/conn.go:1562 +0x329
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: crypto/tls.(*Conn).HandshakeContext(...)
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         crypto/tls/conn.go:1516
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: created by crypto/tls.(*QUICConn).Start in goroutine 335
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         crypto/tls/quic.go:221 +0xba
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: goroutine 337 [select]:
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: github.com/quic-go/quic-go.(*sendQueue).Run(0x3a5e8d8aad50)
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         github.com/quic-go/quic-go@v0.56.0/send_queue.go:84 +0x110
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: github.com/quic-go/quic-go.(*Conn).run.func3()
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         github.com/quic-go/quic-go@v0.56.0/connection.go:582 +0x25
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: created by github.com/quic-go/quic-go.(*Conn).run in goroutine 335
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]:         github.com/quic-go/quic-go@v0.56.0/connection.go:581 +0x1cf
Mar 25 19:45:13 chaotic-v4 syncthing[2479527]: 2026-03-25 19:45:13 INF Reporting crash (path=panic-20260325-194513.log id=4baa344e log.pkg=main)
```

Pinning to a previous working version works: https://gitlab.com/garuda-linux/infra-nix/-/compare/d1cc127475767018bd9df20e13d0af3290a1866b...67e8a20271ab1fed850a965ebfe1e38a71cee3a7
