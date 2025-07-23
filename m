From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-httpbin: init at 2.18.3, nixos/go-httpbin: init module
Date: Wed, 23 Jul 2025 11:06:01 +0000
Message-ID: <427717.c3107049990@nixpkgs.nixlore.dev>
In-Reply-To: <427717@nixpkgs.nixlore.dev>
References: <427717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427717#issuecomment-3107049990
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427717`
Commit: [`d2b06c65021e65df768ba967750873ce494adb39`](https://github.com/NixOS/nixpkgs/commit/d2b06c65021e65df768ba967750873ce494adb39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2b06c65021e65df768ba967750873ce494adb39..pull/427717/head))
Merge: [`c897d8f4abfc58c155dd9f75ddf6d6e8af97f98c`](https://github.com/NixOS/nixpkgs/commit/c897d8f4abfc58c155dd9f75ddf6d6e8af97f98c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16468715507

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427717-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3s77vbijls7sbdwzz0xji9ddfxzkwzy2-go-httpbin-2.18.3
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

  :x: 1 package failed to build:

- go-httpbin

---

Error logs: `aarch64-linux`

go-httpbin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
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
--- FAIL: TestSSE (0.00s)
    --- FAIL: TestSSE/handle_cancelation_during_stream (0.10s)
        handlers_test.go:3527: error making HTTP request: GET http://127.0.0.1:34161/sse?duration=900ms&amp;delay=0&amp;count=2: Get &quot;http://127.0.0.1:34161/sse?duration=900ms&amp;delay=0&amp;count=2&quot;: context deadline exceeded
FAIL
FAIL	github.com/mccutchen/go-httpbin/v2/httpbin	4.513s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- go-httpbin

---

Error logs: `x86_64-darwin`

go-httpbin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 1 [running]:
net/http/httptest.newLocalListener()
	/nix/store/b56ngr9p7x6z368w8m7ps95r3x8gdfv7-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/b56ngr9p7x6z368w8m7ps95r3x8gdfv7-go-1.24.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x63adac0, 0xc0000dc000})
	/nix/store/b56ngr9p7x6z368w8m7ps95r3x8gdfv7-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/mccutchen/go-httpbin/v2/httpbin.newTestServer({0x63adac0?, 0xc0000dc000?})
	/nix/build/nix-build-go-httpbin-2.18.3.drv-0/source/httpbin/handlers_test.go:3676 +0x1d
github.com/mccutchen/go-httpbin/v2/httpbin.newTestEnvironment(...)
	/nix/build/nix-build-go-httpbin-2.18.3.drv-0/source/httpbin/handlers_test.go:3687
github.com/mccutchen/go-httpbin/v2/httpbin.TestMain(0xc00008a8c0)
	/nix/build/nix-build-go-httpbin-2.18.3.drv-0/source/httpbin/handlers_test.go:85 +0x90
main.main()
	_testmain.go:183 +0xa8
FAIL	github.com/mccutchen/go-httpbin/v2/httpbin	0.567s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- go-httpbin

---

Error logs: `aarch64-darwin`

go-httpbin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 1 [running]:
net/http/httptest.newLocalListener()
	/nix/store/f4a0g1p943l61wfvqnpdr73v9bsyfhf2-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/f4a0g1p943l61wfvqnpdr73v9bsyfhf2-go-1.24.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x101227740, 0x14000152000})
	/nix/store/f4a0g1p943l61wfvqnpdr73v9bsyfhf2-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/mccutchen/go-httpbin/v2/httpbin.newTestServer({0x101227740?, 0x14000152000?})
	/nix/build/nix-build-go-httpbin-2.18.3.drv-0/source/httpbin/handlers_test.go:3676 +0x24
github.com/mccutchen/go-httpbin/v2/httpbin.newTestEnvironment(...)
	/nix/build/nix-build-go-httpbin-2.18.3.drv-0/source/httpbin/handlers_test.go:3687
github.com/mccutchen/go-httpbin/v2/httpbin.TestMain(0x14000108780)
	/nix/build/nix-build-go-httpbin-2.18.3.drv-0/source/httpbin/handlers_test.go:85 +0x98
main.main()
	_testmain.go:183 +0x98
FAIL	github.com/mccutchen/go-httpbin/v2/httpbin	0.025s
FAIL</pre>
