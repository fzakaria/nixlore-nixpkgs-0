From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Fri, 09 Oct 2026 00:14:04 +0000
Message-ID: <537215.r5464338285@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#pullrequestreview-5464338285
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the Init PR

Tested on NixOS x86_64 (Plasma 6), building this branch (77a4ece) on top of nixos-unstable. Builds fine, login and chat work. Haven't tried Cowork yet.

A couple of things about the commits:

- Could you squash the version bumps into one `claude-desktop: init at 2.26454.2` commit (and update the PR title)?
- The `maintainers: add ...` commit comes after the init commit, so the init commit doesn't eval on its own. CONTRIBUTING asks for a separate `maintainers: add <handle>` commit before the package, one per handle.

And two small suggestions (optional):

- `buildInputs` includes `qemu_kvm`, `OVMF.fd`, `python3`, `nodejs` and `xdg-utils`, but those aren't libraries the binaries link against, so `autoPatchelfHook` doesn't need them. They're already provided at runtime through the wrapper `PATH` and the FHS env, so they could be dropped from `buildInputs` to keep it to actual link deps.
- On aarch64, the asar patch points Cowork at `${OVMF.fd}/FV/OVMF_CODE.fd`, but I think `OVMF.fd` ships `AAVMF_CODE.fd` there instead (the FHS env already special-cases AAVMF). Since `substituteInPlace` doesn't check that the path exists, Cowork might end up looking for a missing file. Has it been tested on aarch64?

Built the package and drafted this review with help from Claude Code (Opus 5.5). I tested the app myself and checked the points above.
