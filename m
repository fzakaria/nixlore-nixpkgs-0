From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: further systemd unit hardening
Date: Wed, 05 Aug 2026 09:03:54 +0000
Message-ID: <549463.r4862817795@nixpkgs.nixlore.dev>
In-Reply-To: <549463@nixpkgs.nixlore.dev>
References: <549463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549463#pullrequestreview-4862817795
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR further hardens the `services.minecraft-server` systemd unit in the NixOS module to reduce the service’s `systemd-analyze security` exposure score.

**Changes:**
- Add `NoNewPrivileges=true` to prevent gaining additional privileges (e.g., via exec of setuid/setcap binaries).
- Tighten filesystem/IPC restrictions via `ProtectSystem=full` and `RemoveIPC=true`.
- Add a `SystemCallFilter` allow/deny set based on `@system-service` with additional syscall group exclusions.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
