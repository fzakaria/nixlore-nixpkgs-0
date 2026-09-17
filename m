From: "linyiru" <linyiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasso: init at 0.15.0
Date: Thu, 17 Sep 2026 22:45:38 +0000
Message-ID: <564362.c5722221075@nixpkgs.nixlore.dev>
In-Reply-To: <564362@nixpkgs.nixlore.dev>
References: <564362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564362#issuecomment-5722221075
X-GitHub-Login: linyiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the platform boxes: all three the checklist names are now built and run, each on real hardware of that architecture rather than under emulation.

| platform | where | result |
|---|---|---|
| x86_64-linux | local machine, Linux / x86_64 | `nix-build -A sasso`, then `nixpkgs-review wip --staged` → `1 package added: sasso (init at 0.15.0)`, `1 package built: sasso` |
| aarch64-darwin | local machine, macOS / arm64 | same two, same result |
| aarch64-linux | GitHub `ubuntu-24.04-arm` | [public log](https://github.com/momiji-rs/sasso/actions/runs/35282774572) |

The aarch64-linux run takes the `package.nix` from this branch, builds it against a fresh nixpkgs checkout, and asserts the binary emits the same CSS the other two platforms emitted — so it is a check anyone can open and read, not a claim to take on trust. It first asserts `uname -m` is `aarch64`, because a checkbox that can be ticked by an emulator is worth nothing.

`__structuredAttrs = true;` was added after `Lint / nixpkgs-vet` caught its absence; all checks are green now.

Disclosure per the automation/AI policy, separately from the commits: this comment and the CI job it links were written with Claude Code (Claude Opus 5, `claude-opus-5`) and reviewed by me. Every result quoted was produced by running it.
