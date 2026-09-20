From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Sun, 20 Sep 2026 12:29:09 +0000
Message-ID: <561437.r5260549416@nixpkgs.nixlore.dev>
In-Reply-To: <561437@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#pullrequestreview-5260549416
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561437`
Commit: `35cb09835f3a146ffa77089e3597103ba3756f3f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- actionlint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- actionlint

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- actionlint

---

actionlint
<pre>testing.tRunner.func1.2({0x103010c60, 0x6b7c6d521470})
	/nix/store/ynhaddwnkhvlr6qn7scbrj1515k52gnw-go-1.26.7/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/ynhaddwnkhvlr6qn7scbrj1515k52gnw-go-1.26.7/share/go/src/testing/testing.go:1977 +0x318
panic({0x103010c60?, 0x6b7c6d521470?})
	/nix/store/ynhaddwnkhvlr6qn7scbrj1515k52gnw-go-1.26.7/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/ynhaddwnkhvlr6qn7scbrj1515k52gnw-go-1.26.7/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/ynhaddwnkhvlr6qn7scbrj1515k52gnw-go-1.26.7/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1030c74c0, 0x1030c1df0})
	/nix/store/ynhaddwnkhvlr6qn7scbrj1515k52gnw-go-1.26.7/share/go/src/net/http/httptest/server.go:107 +0x28
actionlint.kjanat.dev/scripts/generate-webhook-events.TestFetchURL(0x6b7c6d654fc8)
	/nix/var/nix/builds/nix-17392-222289636/source/scripts/generate-webhook-events/main_test.go:124 +0x3c
testing.tRunner(0x6b7c6d654fc8, 0x1030c1d40)
	/nix/store/ynhaddwnkhvlr6qn7scbrj1515k52gnw-go-1.26.7/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/ynhaddwnkhvlr6qn7scbrj1515k52gnw-go-1.26.7/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	actionlint.kjanat.dev/scripts/generate-webhook-events	1.221s
FAIL</pre>

---

Test failure on darwin is due to networking issues in the sandbox - but I'm confused on why a tool like `actionlint` needs to set up a http test for tests anyway?

If the use-case is valid, `__darwinAllowLocalNetworking = true;` could help.
