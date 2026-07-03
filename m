From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfs: install userspace utils for the new NTFS (NTFSPLUS) driver
Date: Fri, 03 Jul 2026 07:25:45 +0000
Message-ID: <538047.r4623731757@nixpkgs.nixlore.dev>
In-Reply-To: <538047@nixpkgs.nixlore.dev>
References: <538047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538047#pullrequestreview-4623731757
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the NixOS NTFS filesystem support module to prefer the newer userspace tooling for the in-kernel NTFSPLUS driver on newer kernels, and documents the behavioral change in the NixOS 26.11 release notes.

**Changes:**
- Switch `boot.supportedFilesystems.ntfs` to install `ntfsprogs-plus` on Linux kernel ≥ 7.1 (unless `boot.supportedFilesystems.ntfs-3g` is enabled).
- Keep `ntfs3g` as the fallback for older kernels or when `ntfs-3g` is explicitly requested.
- Add a 26.11 release note describing the new selection behavior.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| nixos/modules/tasks/filesystems/ntfs.nix | Selects between `ntfsprogs-plus` and `ntfs3g` based on kernel version and `ntfs-3g` flag; attempts to add initrd module handling. |
| nixos/doc/manual/release-notes/rl-2611.section.md | Documents the new package selection behavior for NTFS support on kernel ≥ 7.1. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
