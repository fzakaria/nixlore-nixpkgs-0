From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lock-kernel-modules: filter built-in pseudo-filesystems from boot.kernelModules
Date: Sat, 04 Apr 2026 17:09:47 +0000
Message-ID: <506678.r4058678287@nixpkgs.nixlore.dev>
In-Reply-To: <506678@nixpkgs.nixlore.dev>
References: <506678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506678#pullrequestreview-4058678287
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR prevents `security.lockKernelModules` from adding kernel built-in pseudo-filesystem types (e.g., `tmpfs`, `proc`, `sysfs`) to `boot.kernelModules`, avoiding `systemd-modules-load` warnings like “Failed to find module 'tmpfs'” at boot.

**Changes:**
- Introduces a `builtinFS` list of pseudo-filesystem types.
- Filters those types out when constructing `boot.kernelModules` from configured `fileSystems.*.fsType`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
