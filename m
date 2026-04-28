From: "dsaard" <dsaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/parallels-guest: fix prltoolsd on NixOS for Parallels 26+
Date: Tue, 28 Apr 2026 21:15:06 +0000
Message-ID: <513034.c4339110593@nixpkgs.nixlore.dev>
In-Reply-To: <513034@nixpkgs.nixlore.dev>
References: <513034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513034#issuecomment-4339110593
X-GitHub-Login: dsaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


https://github.com/user-attachments/assets/becd5c82-771b-4589-b1dd-96f001a5c9f4
Thanks for the detailed feedback!

**Testing configuration:**
- Parallels Desktop 26.3.0-57392
- Apple Silicon Mac (aarch64)
- NixOS 25.05 aarch64 VM — freshly created in Parallels 26 (not migrated from an older version)

The `/mnt/psf` path appears to be the default for **newly created VMs in Parallels 26+**. VMs that were **migrated from older Parallels versions** seem to retain `/media/psf`. This would explain why you're seeing `/media/psf` on 26.3.1 — if your test VM was originally created in an older Parallels version, the mount path may not have changed.

Could you confirm whether your NixOS VM was freshly created in Parallels 26, or migrated from an earlier version?

Regarding the suggestion to update the patching in `prl-tools/package.nix`: I'll look into that approach. The current fix creates `/mnt/psf` via `systemd.tmpfiles` in the NixOS module since that's where the path expectation lives — but if a patch at the `prl-tools` level is preferred, I can move it there.
