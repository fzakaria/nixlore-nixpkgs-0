From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-httpbin: init at 2.18.3, nixos/go-httpbin: init module
Date: Wed, 23 Jul 2025 12:13:09 +0000
Message-ID: <427717.c3107686297@nixpkgs.nixlore.dev>
In-Reply-To: <427717@nixpkgs.nixlore.dev>
References: <427717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427717#issuecomment-3107686297
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427717`
Commit: [`4fcb2797c91caac319550175f01493bf1dbe707d`](https://github.com/NixOS/nixpkgs/commit/4fcb2797c91caac319550175f01493bf1dbe707d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4fcb2797c91caac319550175f01493bf1dbe707d..pull/427717/head))
Merge: [`8db6340d857ff30d9f7262419d1dca5c68b665e6`](https://github.com/NixOS/nixpkgs/commit/8db6340d857ff30d9f7262419d1dca5c68b665e6)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16470112835

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427717-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4d147q43fcndxcnmkpf7rhl0zp8dppjk-go-httpbin-2.18.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427717-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/aga8cv6gkn0lmgx3h6m4bp0m52mmp78z-go-httpbin-2.18.3
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- go-httpbin

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- go-httpbin

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- go-httpbin

---

Error logs: `x86_64-darwin`

go-httpbin
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/go-httpbin
Building subPackage ./httpbin
Building subPackage ./httpbin/cmd
Building subPackage ./httpbin/digest
Building subPackage ./httpbin/websocket
Building subPackage ./internal/testing/assert
Building subPackage ./internal/testing/must
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestSSE (0.01s)
    --- FAIL: TestSSE/writes_are_actually_incremmental (0.07s)
        handlers_test.go:3467: HTTP request: GET http://127.0.0.1:49201/sse?duration=100ms&amp;count=3 =&gt; 200 OK (3.844083ms)
        handlers_test.go:3495: expected value between 47ms and 53ms, got 59.955125ms
FAIL
FAIL	github.com/mccutchen/go-httpbin/v2/httpbin	6.505s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- go-httpbin

---

Error logs: `aarch64-darwin`

go-httpbin
<pre>Building subPackage ./cmd/go-httpbin
Building subPackage ./httpbin
Building subPackage ./httpbin/cmd
Building subPackage ./httpbin/digest
Building subPackage ./httpbin/websocket
Building subPackage ./internal/testing/assert
Building subPackage ./internal/testing/must
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestDrip (0.00s)
    --- FAIL: TestDrip/writes_are_actually_incremmental (0.10s)
        handlers_test.go:2226: HTTP request: GET http://127.0.0.1:49221/drip?duration=100ms&amp;numbytes=3 =&gt; 200 OK (342.708µs)
        handlers_test.go:2259: expected value between 47ms and 53ms, got 55.39675ms
--- FAIL: TestSSE (0.00s)
    --- FAIL: TestSSE/writes_are_actually_incremmental (0.11s)
        handlers_test.go:3467: HTTP request: GET http://127.0.0.1:49221/sse?duration=100ms&amp;count=3 =&gt; 200 OK (1.114375ms)
        handlers_test.go:3495: expected value between 47ms and 53ms, got 60.763625ms
FAIL
FAIL	github.com/mccutchen/go-httpbin/v2/httpbin	5.719s
FAIL</pre>
