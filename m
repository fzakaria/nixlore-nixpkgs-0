From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: buildGo125Module -> buildGoModule where trivial
Date: Thu, 27 Aug 2026 22:10:11 +0000
Message-ID: <557134.c5445808411@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134#issuecomment-5445808411
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557134`
Commit: `bcc90f4d62fe2c72ada692461acbfcc0aa78d19c`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- gitlab-container-registry
- go-camo

  :white_check_mark: 8 packages built:

- burstui
- f2
- go-away
- gobuster
- gotosocial
- jjui
- plakar
- teleport (teleport_18)

---

gitlab-container-registry
<pre>
goroutine 584 [select, 9 minutes]:
database/sql.(*DB).connectionOpener(0x7fac5bc845b0, {0x10419b9f0, 0x7fac5be1c320})
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/database/sql/sql.go:1261 +0x84
created by database/sql.OpenDB in goroutine 580
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/database/sql/sql.go:841 +0x114

goroutine 583 [select, 9 minutes]:
database/sql.(*DB).connectionOpener(0x7fac5bc841a0, {0x10419b9f0, 0x7fac5be1c2d0})
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/database/sql/sql.go:1261 +0x84
created by database/sql.OpenDB in goroutine 580
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/database/sql/sql.go:841 +0x114

goroutine 581 [select, 9 minutes]:
database/sql.(*DB).connectionOpener(0x7fac5bf01ad0, {0x10419b9f0, 0x7fac5be1c230})
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/database/sql/sql.go:1261 +0x84
created by database/sql.OpenDB in goroutine 580
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/database/sql/sql.go:841 +0x114
FAIL	github.com/docker/distribution/registry/datastore	600.358s
FAIL</pre>

go-camo
<pre>testing.tRunner.func1.2({0x105808520, 0x675a5de1a340})
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:1977 +0x318
panic({0x105808520?, 0x675a5de1a340?})
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1058e34a0, 0x675a5de00320})
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/cactus/go-camo/v2/pkg/camo.TestTimeout(0x675a5de32248)
	/nix/var/nix/builds/nix-69510-525792969/source/pkg/camo/proxy_timeout_test.go:36 +0x12c
testing.tRunner(0x675a5de32248, 0x1058dced8)
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/cactus/go-camo/v2/pkg/camo	0.215s
FAIL</pre>
