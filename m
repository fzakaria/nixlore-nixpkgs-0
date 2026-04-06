From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-root: 0.15.0-unstable-2026-02-12 -> 0.16.0
Date: Mon, 06 Apr 2026 10:27:35 +0000
Message-ID: <506941.c4191696878@nixpkgs.nixlore.dev>
In-Reply-To: <506941@nixpkgs.nixlore.dev>
References: <506941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506941#issuecomment-4191696878
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506941`
Commit: [`9ec3e45cd764734d3d7d80ebb2b74a142d1daef1`](https://github.com/NixOS/nixpkgs/commit/9ec3e45cd764734d3d7d80ebb2b74a142d1daef1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ec3e45cd764734d3d7d80ebb2b74a142d1daef1..pull/506941/head))
Merge: [`9e2ae6edaf72425bde04e3c47f5ee7b03670593b`](https://github.com/NixOS/nixpkgs/commit/9e2ae6edaf72425bde04e3c47f5ee7b03670593b)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/24027860354

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- u-root
- u-root-cmds

---

Error logs: `x86_64-linux`

u-root
<pre>io.copyBuffer({0x8cee80, 0x37ff85108ba0}, {0x8ce898, 0x37ff85002168}, {0x0, 0x0, 0x0})
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/io/io.go:415 +0x151
io.Copy(...)
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/io/io.go:388
os.genericWriteTo(0x37ff85002168?, {0x8cee80?, 0x37ff85108ba0?})
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/os/file.go:295 +0x35
os.(*File).WriteTo(0x37ff85002168, {0x8cee80, 0x37ff85108ba0})
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/os/file.go:273 +0x9c
io.copyBuffer({0x8cee80, 0x37ff85108ba0}, {0x8ce918, 0x37ff85002168}, {0x0, 0x0, 0x0})
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/io/io.go:411 +0x9d
io.Copy(...)
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/os/exec/exec.go:602 +0x34
os/exec.(*Cmd).Start.func2(0x37ff8505e770?)
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/os/exec/exec.go:757 +0x2c
created by os/exec.(*Cmd).Start in goroutine 109
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/os/exec/exec.go:756 +0x92e
FAIL	github.com/u-root/u-root	600.130s
FAIL</pre>

u-root-cmds
<pre>created by github.com/Netflix/go-expect.NewPassthroughPipe in goroutine 66
	/build/source/vendor/github.com/Netflix/go-expect/passthrough_pipe.go:40 +0x106

goroutine 67 [select]:
io.(*pipe).read(0x3351bd7de180, {0x3351bd90210a, 0xef6, 0x3351bd7c00e0?})
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/io/pipe.go:57 +0xa7
io.(*PipeReader).Read(0xb0?, {0x3351bd90210a?, 0x5?, 0xffffffffffffffff?})
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/io/pipe.go:134 +0x1a
bufio.(*Reader).fill(0x3351bd76bf50)
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/bufio/bufio.go:113 +0x103
bufio.(*Reader).ReadSlice(0x3351bd76bf50, 0xa)
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/bufio/bufio.go:377 +0x29
bufio.(*Reader).ReadLine(0x3351bd76bf50)
	/nix/store/ckcq2mj8zk0drhaaacy6mp9d924hnr4m-go-1.26.1/share/go/src/bufio/bufio.go:406 +0x25
github.com/Netflix/go-expect.NewTestWriter.func1()
	/build/source/vendor/github.com/Netflix/go-expect/test_log.go:48 +0x1ac
created by github.com/Netflix/go-expect.NewTestWriter in goroutine 66
	/build/source/vendor/github.com/Netflix/go-expect/test_log.go:42 +0xf5
FAIL	github.com/u-root/u-root/cmds/core/gosh	600.053s
FAIL</pre>

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- u-root
- u-root-cmds
