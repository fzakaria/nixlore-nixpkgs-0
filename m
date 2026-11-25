From: "postlmc" <postlmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Wed, 25 Nov 2026 02:52:25 +0000
Message-ID: <587973.c7151297969@nixpkgs.nixlore.dev>
In-Reply-To: <587973@nixpkgs.nixlore.dev>
References: <587973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587973#issuecomment-7151297969
X-GitHub-Login: postlmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I could really use a 2.x build delivered with nix (well, devbox) on Mac, so posting this in hopes it helps even a little bit._

PR #592133 merged opencode 2.4.1 after this PR was last rebased, so it now conflicts on the two `outputHash` lines. To save a round trip, I applied this PR on master `ab81668a399b` (opencode 2.4.1) and recomputed both hashes. Both machines used the same tree, and both kept the output under Hydra's limit:

| System         | `node_modules` outputHash                             | narSize                    |
|----------------|-------------------------------------------------------|----------------------------|
| aarch64-darwin | `sha256-mQv7N7CZvutyXspDj1pfQi2PDFb0Shq4veRDyr34orA=` | 2,089,647,408 B (1.95 GiB) |
| x86_64-linux   | `sha256-6YbmA85jk5ag43cukmb+XNTEmxijyXZQ6SA8fFNa9Ks=` | 2,662,690,680 B (2.48 GiB) |

On both systems, rebuilding `node_modules` with `nix-build --check` gave byte-identical output. `nixpkgs-review`, pinned to `ab81668a399b` with `--branch`, built `opencode`, `opencode-desktop`, and `vimPlugins.opencode-nvim`. I didn't test aarch64-linux, and the hashes only apply at 2.4.1. If another version bump lands first, they'll need recomputing. (which I will happily do again)

_Disclaimer: I used Claude Code (Claude Opus 5.5) to help run these builds. The hashes, sizes, and results come from the commands' output on my two machines._

nixpkgs-review results
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `aarch64-darwin`

  ✅ 3 packages built:

- opencode
- opencode-desktop
- vimPlugins.opencode-nvim

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  ✅ 3 packages built:

- opencode
- vimPlugins.opencode-nvim
- opencode-desktop
