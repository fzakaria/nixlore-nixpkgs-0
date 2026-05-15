From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Fri, 15 May 2026 12:58:44 +0000
Message-ID: <520433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, when a manifest was removed from NixOS configuration, its symlink
still remained inside `/var/lib/rancher/k3s/server/manifests`.

Manifests are now managed declaratively through a linkFarm in the Nix store:
- Static symlink: `manifests/nixos` → linkFarm in Nix store
- k3s/rke2 scan subdirectories recursively, pick up changes within 15s

When manifests are removed from the config, the linkFarm derivation
changes, the activation script updates the symlink, and the stale files
disappear naturally — no dangling symlinks.

@moduon MT-14138

> This pull request was partially written with LLM assistance (opencode). The author reviewed and maintains all generated code.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520433
base-commit: 4e943fbcb4b3ebdf717d552458794b9d52c40700
