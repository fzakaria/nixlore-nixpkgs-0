From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.3 -> 1.86.2
Date: Thu, 31 Jul 2025 21:09:48 +0000
Message-ID: <428442.c3141346768@nixpkgs.nixlore.dev>
In-Reply-To: <428442@nixpkgs.nixlore.dev>
References: <428442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428442#issuecomment-3141346768
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir can you try to build on Darwin? I'm running into errors on `TestProtocolQEMU` and `TestProtocolUnixDgram` every time, and occasionally errors in `tsconsensus` (timeout at 600s/5min)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428442`
Commit: `0a1c3249a287685384b066b2b1cc47a31bfafd7d`

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- tailscale
- tailscale.derper
- trayscale

  :white_check_mark: 2 packages built:

- tailscale-gitops-pusher
- tailscale-nginx-auth

---

Error logs: `x86_64-darwin`

tailscale
<pre>github.com/hashicorp/raft.(*raftState).goFunc.func1()
	/private/tmp/nix-build-tailscale-1.86.2.drv-0/source/vendor/github.com/hashicorp/raft/state.go:149 +0x50
created by github.com/hashicorp/raft.(*raftState).goFunc in goroutine 39
	/private/tmp/nix-build-tailscale-1.86.2.drv-0/source/vendor/github.com/hashicorp/raft/state.go:147 +0x76

goroutine 7478 [select]:
github.com/hashicorp/raft.(*NetworkTransport).listen(0xc0022dd0a0)
	/private/tmp/nix-build-tailscale-1.86.2.drv-0/source/vendor/github.com/hashicorp/raft/net_transport.go:586 +0x1aa
created by github.com/hashicorp/raft.NewNetworkTransportWithConfig in goroutine 39
	/private/tmp/nix-build-tailscale-1.86.2.drv-0/source/vendor/github.com/hashicorp/raft/net_transport.go:242 +0x2ac

goroutine 7480 [select, 9 minutes]:
github.com/hashicorp/raft.(*Raft).runFSM(0xc00258edc8)
	/private/tmp/nix-build-tailscale-1.86.2.drv-0/source/vendor/github.com/hashicorp/raft/fsm.go:240 +0x265
github.com/hashicorp/raft.(*raftState).goFunc.func1()
	/private/tmp/nix-build-tailscale-1.86.2.drv-0/source/vendor/github.com/hashicorp/raft/state.go:149 +0x50
created by github.com/hashicorp/raft.(*raftState).goFunc in goroutine 39
	/private/tmp/nix-build-tailscale-1.86.2.drv-0/source/vendor/github.com/hashicorp/raft/state.go:147 +0x76
FAIL	tailscale.com/tsconsensus	600.084s
FAIL</pre>
