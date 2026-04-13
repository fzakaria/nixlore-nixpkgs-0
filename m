From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: fix user service ExecStart when systemService = false
Date: Mon, 13 Apr 2026 20:12:38 +0000
Message-ID: <509705.r4101631634@nixpkgs.nixlore.dev>
In-Reply-To: <509705@nixpkgs.nixlore.dev>
References: <509705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509705#pullrequestreview-4101631634
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Fixes the Syncthing NixOS module so that when `services.syncthing.systemService = false`, the user unit’s `ExecStart` matches the NixOS-evaluated configuration (config/data/gui paths and extra flags) rather than relying on the upstream unit’s defaults.

**Changes:**
- Refactors the Syncthing `ExecStart` command into a shared `execStart` let-binding.
- Reuses `execStart` in the system service definition.
- Adds a `systemd.user.services.syncthing` override (when `systemService = false`) that resets the upstream `ExecStart` and sets the NixOS-evaluated one.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
