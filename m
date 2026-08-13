From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.15.1
Date: Thu, 13 Aug 2026 04:10:44 +0000
Message-ID: <551948.c5275853916@nixpkgs.nixlore.dev>
In-Reply-To: <551948@nixpkgs.nixlore.dev>
References: <551948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551948#issuecomment-5275853916
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated using https://github.com/jian-lin/niriga.
Run: https://github.com/panchoh/niriga/actions/runs/31665330738

Second time is the charm :stuck_out_tongue_winking_eye:.
This time `aarch64-linux` passed ok.
Not so for `aarch64-darwin`, though¹.

**EDIT** ¹: Which is to be expected, as stated in the [docs](https://docs.scion.org/en/latest/dev/setup.html#macos-apple-silicon-prerequisites):

> [!WARNING]
> Currently, ARM64 isn’t an officially supported development platform, and you may face unresolved issues, particularly when executing integration tests. Running Lima in QEMU x86_64 emulation will work, but is too slow for practical use.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551948`
Commit: `d7542a52d7500bedbd919139f8652ce057101b78`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- scion
- scion-bootstrapper

---

scion
<pre>    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:95: rpc error: code = Unavailable desc = connection error: desc = &quot;error reading server preface: CONNECTION_REFUSED (remote)&quot;
    net_test.go:110:
        	Error Trace:	/nix/var/nix/builds/nix-7370-1048567680/source/pkg/snet/squic/net_test.go:110
        	Error:      	&quot;137&quot; is not less than &quot;50&quot;
        	Test:       	TestAcceptLoopParallelism
FAIL
FAIL	github.com/scionproto/scion/pkg/snet/squic	1.653s
FAIL</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551948`
Commit: `d7542a52d7500bedbd919139f8652ce057101b78`

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- scion
- scion-bootstrapper

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551948`
Commit: `d7542a52d7500bedbd919139f8652ce057101b78`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- scion
- scion-bootstrapper
