From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsshd: fix tests on Darwin
Date: Sun, 18 Jan 2026 09:20:28 +0000
Message-ID: <481262.c3765093115@nixpkgs.nixlore.dev>
In-Reply-To: <481262@nixpkgs.nixlore.dev>
References: <481262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481262#issuecomment-3765093115
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481262`
Commit: [`defaa6abf74f62e949b196219822d67db67f651c`](https://github.com/NixOS/nixpkgs/commit/defaa6abf74f62e949b196219822d67db67f651c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/defaa6abf74f62e949b196219822d67db67f651c..pull/481262/head))
Merge: [`cb645234ab2106fd515bdf59600a2c29746b79fd`](https://github.com/NixOS/nixpkgs/commit/cb645234ab2106fd515bdf59600a2c29746b79fd)

Logs: https://github.com/ljxfstorm/nixpkgs-review-gha/actions/runs/21109207046

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tsshd

---

Error logs: `x86_64-darwin`

tsshd
<pre>Building subPackage ./tsshd
buildPhase completed in 1 minutes 5 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
2026/01/18 09:19:59 failed to sufficiently increase receive buffer size (was: 768 kiB, wanted: 7168 kiB, got: 6144 kiB). See https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes for details.
--- FAIL: TestQUIC_InitialPacketSize (0.05s)
    quic_test.go:125: newQuicClient failed (mtu=1400): quic dail [127.0.0.1:56668] failed: write udp [::]:59353-&gt;127.0.0.1:56668: sendmsg: operation not permitted
panic: Fail in goroutine after TestQUIC_InitialPacketSize has completed

goroutine 60 [running]:
testing.(*common).Fail(0xc0001e4700)
	/nix/store/wzakp2xy6if4n2b4fb1fkdjwilwlpifk-go-1.25.5/share/go/src/testing/testing.go:960 +0xca
testing.(*common).Errorf(0xc0001e4700, {0x21c9a57?, 0xc00017e2a0?}, {0xc0000fdfb0?, 0x1?, 0xc00017f5e0?})
	/nix/store/wzakp2xy6if4n2b4fb1fkdjwilwlpifk-go-1.25.5/share/go/src/testing/testing.go:1205 +0x59
github.com/trzsz/tsshd/tsshd.TestQUIC_InitialPacketSize.func1.2()
	/nix/build/nix-24218-705530512/source/tsshd/quic_test.go:93 +0xcf
created by github.com/trzsz/tsshd/tsshd.TestQUIC_InitialPacketSize.func1 in goroutine 55
	/nix/build/nix-24218-705530512/source/tsshd/quic_test.go:86 +0x2a5
FAIL	github.com/trzsz/tsshd/tsshd	3.229s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tsshd

---

Error logs: `aarch64-darwin`

tsshd
<pre>Building subPackage ./cmd/tsshd
Building subPackage ./tsshd
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
2026/01/18 09:11:00 failed to sufficiently increase receive buffer size (was: 768 kiB, wanted: 7168 kiB, got: 6144 kiB). See https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes for details.
--- FAIL: TestQUIC_InitialPacketSize (0.00s)
    quic_test.go:125: newQuicClient failed (mtu=1400): quic dail [127.0.0.1:51268] failed: write udp [::]:52317-&gt;127.0.0.1:51268: sendmsg: operation not permitted
panic: Fail in goroutine after TestQUIC_InitialPacketSize has completed

goroutine 32 [running]:
testing.(*common).Fail(0x14000083c00)
	/nix/store/fy2aq0rg6vbiyjfdpqy3429hqsan7iwm-go-1.25.5/share/go/src/testing/testing.go:960 +0xbc
testing.(*common).Errorf(0x14000083c00, {0x1027521e9?, 0x14000180380?}, {0x14000058fa8?, 0x0?, 0x0?})
	/nix/store/fy2aq0rg6vbiyjfdpqy3429hqsan7iwm-go-1.25.5/share/go/src/testing/testing.go:1205 +0x60
github.com/trzsz/tsshd/tsshd.TestQUIC_InitialPacketSize.func1.2()
	/nix/build/nix-8576-2034501489/source/tsshd/quic_test.go:93 +0xc8
created by github.com/trzsz/tsshd/tsshd.TestQUIC_InitialPacketSize.func1 in goroutine 27
	/nix/build/nix-8576-2034501489/source/tsshd/quic_test.go:86 +0x200
FAIL	github.com/trzsz/tsshd/tsshd	2.025s
FAIL</pre>
