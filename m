From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [25.11] embree: fix source hash
Date: Fri, 30 Oct 2026 19:51:52 +0000
Message-ID: <581108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581108
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a hash mismatch when fetching `embree.src`:

```
error: hash mismatch in fixed-output derivation
         specified: sha256-bHVokEfnTW2cJqx3Zz2x1hIH07WamPAVFY9tiv6nHd0=
            got:    sha256-vgtN7bdFQShRcvuGyuf+gIu/vIEvayQCeXMqlejxi7M=
```

The 4.3.3 -> 4.4.0 bump (c1bbd741e009) kept the 4.3.3 hash, so caches have been serving 4.3.3 sources as 4.4.0. This sets the correct 4.4.0 hash. Master is unaffected (fixed by the 4.4.1 bump).

Reproduce: `nix build github:NixOS/nixpkgs/release-25.11#embree.src --rebuild`

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581108
base-commit: cd648d6ea62bc0ffba91e61fcfe5e33c1e2004b1
