From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bash: clarify interactive variant metadata
Date: Wed, 08 Jul 2026 01:19:04 +0000
Message-ID: <539426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539426
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- distinguish the interactive and non-interactive Bash variants in `meta.description`
- extend `meta.longDescription` to say whether readline-backed interactive features are included

## Testing

- `nix-instantiate --parse pkgs/shells/bash/5.nix >/dev/null`
- `nix eval --impure --json --expr 'let pkgs = import ./. {}; in { bash = pkgs.bash.meta.description; bashInteractive = pkgs.bashInteractive.meta.description; bashNonInteractive = pkgs.bashNonInteractive.meta.description; }'`\n- `nix-build -A bash -A bashNonInteractive --no-out-link --dry-run`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539426
base-commit: bd3c09ca2a2858daa15f26eb557faa4709635a41
