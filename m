From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobuster: 3.8.1 -> 3.8.2
Date: Fri, 12 Sep 2025 22:02:09 +0000
Message-ID: <442461.c3286964081@nixpkgs.nixlore.dev>
In-Reply-To: <442461@nixpkgs.nixlore.dev>
References: <442461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442461#issuecomment-3286964081
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fails on Darwin

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442461`
Commit: `466057deffe8f0a1ab549d71b8b3525b72579438`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gobuster

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gobuster

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- gobuster

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gobuster

---

Error logs: `x86_64-darwin`

gobuster
<pre>testing.tRunner.func1()
        /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x3fdc940?, 0xc00040e050?})
        /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
        /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
        /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x405f480, 0xc000416c80})
        /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/OJ/gobuster/v3/libgobuster.httpServerT(0xc000119dc0, {0xc000414070, 0x64})
        /private/tmp/nix-build-gobuster-3.8.2.drv-1/source/libgobuster/http_test.go:26 +0x8d
github.com/OJ/gobuster/v3/libgobuster.TestRequest(0xc000119dc0)
        /private/tmp/nix-build-gobuster-3.8.2.drv-1/source/libgobuster/http_test.go:55 +0xbc
testing.tRunner(0xc000119dc0, 0x405b948)
        /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
        /nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL    github.com/OJ/gobuster/v3/libgobuster   0.449s
FAIL</pre>

---

Error logs: `aarch64-darwin`

gobuster
<pre>testing.tRunner.func1()
        /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1875 +0x31c
panic({0x104fc9800?, 0x14000030780?})
        /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
        /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
        /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x10504c0c0, 0x14000071420})
        /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/OJ/gobuster/v3/libgobuster.httpServerT(0x140001648c0, {0x1400007ea80, 0x64})
        /private/tmp/nix-build-gobuster-3.8.2.drv-0/source/libgobuster/http_test.go:26 +0x8c
github.com/OJ/gobuster/v3/libgobuster.TestRequest(0x140001648c0)
        /private/tmp/nix-build-gobuster-3.8.2.drv-0/source/libgobuster/http_test.go:55 +0x8c
testing.tRunner(0x140001648c0, 0x1050485a8)
        /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
        /nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1997 +0x364
FAIL    github.com/OJ/gobuster/v3/libgobuster   0.016s
FAIL</pre>
