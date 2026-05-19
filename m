From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: fix testing compilation and darwin issues
Date: Tue, 19 May 2026 20:15:13 +0000
Message-ID: <513197.c4491658522@nixpkgs.nixlore.dev>
In-Reply-To: <513197@nixpkgs.nixlore.dev>
References: <513197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513197#issuecomment-4491658522
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513197`
Commit: [`be9d17b0b44ae5af4122b723bc6047bb3a8b3849`](https://github.com/NixOS/nixpkgs/commit/be9d17b0b44ae5af4122b723bc6047bb3a8b3849) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be9d17b0b44ae5af4122b723bc6047bb3a8b3849..pull/513197/head))
Merge: [`bc19534148e608fc50589a7db46785fc8ac83844`](https://github.com/NixOS/nixpkgs/commit/bc19534148e608fc50589a7db46785fc8ac83844)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/26122235738

---
### `x86_64-linux`

  :x: 1 package failed to build:

- beszel

---

beszel
<pre>Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/henrygd/beszel/agent	1.508s
ok  	github.com/henrygd/beszel/agent/battery	0.011s
ok  	github.com/henrygd/beszel/agent/deltatracker	0.004s
ok  	github.com/henrygd/beszel/agent/health	0.005s
ok  	github.com/henrygd/beszel/agent/utils	0.005s
ok  	github.com/henrygd/beszel/internal/alerts	19.638s
ok  	github.com/henrygd/beszel/internal/cmd/agent	0.007s
ok  	github.com/henrygd/beszel/internal/entities/smart	0.004s
--- FAIL: TestServiceUpdateCPUPercent (0.00s)
    --- FAIL: TestServiceUpdateCPUPercent/subsequent_call_calculates_CPU_percentage (0.00s)
        systemd_test.go:76:
            	Error Trace:	/build/source/internal/entities/systemd/systemd_test.go:76
            	Error:      	&quot;200&quot; is not less than or equal to &quot;100&quot;
            	Test:       	TestServiceUpdateCPUPercent/subsequent_call_calculates_CPU_percentage
            	Messages:   	CPU usage should not exceed 100%
FAIL
FAIL	github.com/henrygd/beszel/internal/entities/systemd	0.004s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- beszel

---

beszel
<pre>Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/henrygd/beszel/agent	1.492s
ok  	github.com/henrygd/beszel/agent/battery	0.006s
ok  	github.com/henrygd/beszel/agent/deltatracker	0.003s
ok  	github.com/henrygd/beszel/agent/health	0.003s
ok  	github.com/henrygd/beszel/agent/utils	0.004s
ok  	github.com/henrygd/beszel/internal/alerts	16.099s
ok  	github.com/henrygd/beszel/internal/cmd/agent	0.006s
ok  	github.com/henrygd/beszel/internal/entities/smart	0.003s
--- FAIL: TestServiceUpdateCPUPercent (0.00s)
    --- FAIL: TestServiceUpdateCPUPercent/subsequent_call_calculates_CPU_percentage (0.00s)
        systemd_test.go:76:
            	Error Trace:	/build/source/internal/entities/systemd/systemd_test.go:76
            	Error:      	&quot;200&quot; is not less than or equal to &quot;100&quot;
            	Test:       	TestServiceUpdateCPUPercent/subsequent_call_calculates_CPU_percentage
            	Messages:   	CPU usage should not exceed 100%
FAIL
FAIL	github.com/henrygd/beszel/internal/entities/systemd	0.004s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beszel

---

beszel
<pre>testing.tRunner.func1.2({0x5d25d80, 0x7b47e90ad10})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:1977 +0x349
panic({0x5d25d80?, 0x7b47e90ad10?})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x5df7a20, 0x7b47e799810})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/henrygd/beszel/agent.TestCheckDockerVersion.func1(0x7b47ea94b48)
	/nix/build/nix-9261-3872215426/source/agent/docker_test.go:595 +0x125
testing.tRunner(0x7b47ea94b48, 0x7b47e5ce1e0)
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 359
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/henrygd/beszel/agent	0.862s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beszel

---

beszel
<pre>testing.tRunner.func1.2({0x100dbe480, 0x922bcd94cc0})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1977 +0x318
panic({0x100dbe480?, 0x922bcd94cc0?})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x100e92280, 0x922bcbe37a0})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/henrygd/beszel/agent.TestCheckDockerVersion.func1(0x922bce5ed88)
	/nix/build/nix-5963-112696906/source/agent/docker_test.go:595 +0xdc
testing.tRunner(0x922bce5ed88, 0x922bccda000)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 317
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/henrygd/beszel/agent	0.142s
FAIL</pre>
