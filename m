From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2026.10.1 -> 2026.10.3
Date: Thu, 22 Oct 2026 10:10:59 +0000
Message-ID: <576762.c6338229524@nixpkgs.nixlore.dev>
In-Reply-To: <576762@nixpkgs.nixlore.dev>
References: <576762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576762#issuecomment-6338229524
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576762`
Commit: `6ed958b166ece07c2ef51894610b876cbcda6a93`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- cloudflared

---
### `aarch64-darwin`

  ✅ 1 package built:

- cloudflared

---

cloudflared
<pre>github.com/quic-go/quic-go.(*baseServer).run(0x6e0d635dc900)
	/build/source/vendor/github.com/quic-go/quic-go/server.go:299 +0xbc
created by github.com/quic-go/quic-go.newServer in goroutine 71
	/build/source/vendor/github.com/quic-go/quic-go/server.go:285 +0x37c

goroutine 20 [select]:
github.com/quic-go/quic-go.(*baseServer).runSendQueue(0x6e0d635dc900)
	/build/source/vendor/github.com/quic-go/quic-go/server.go:312 +0x100
created by github.com/quic-go/quic-go.newServer in goroutine 71
	/build/source/vendor/github.com/quic-go/quic-go/server.go:286 +0x3c4

goroutine 21 [chan receive]:
github.com/cloudflare/cloudflared/quic.testDatagram.func1()
	/build/source/quic/datagram_test.go:170 +0x1c4
golang.org/x/sync/errgroup.(*Group).Go.func1()
	/build/source/vendor/golang.org/x/sync/errgroup/errgroup.go:93 +0x4c
created by golang.org/x/sync/errgroup.(*Group).Go in goroutine 71
	/build/source/vendor/golang.org/x/sync/errgroup/errgroup.go:78 +0x98
FAIL	github.com/cloudflare/cloudflared/quic	600.336s
FAIL</pre>

---

edit: failure on aarch64-linux is likely due to application firewall interfering with the tests. I left this running unattended last night just to test my nixpkgs-review config
