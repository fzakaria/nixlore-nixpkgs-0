From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: handle transition to socket activation
Date: Fri, 19 Jun 2026 16:10:35 +0000
Message-ID: <533299.r4534124646@nixpkgs.nixlore.dev>
In-Reply-To: <533299@nixpkgs.nixlore.dev>
References: <533299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533299#pullrequestreview-4534124646
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates `switch-to-configuration-ng` to correctly handle transitions where a service becomes socket-activated in the new generation, preventing the service from being started directly while its new `.socket` unit is concurrently being activated by `sockets.target` (which can otherwise trigger systemd socket-activation races/errors).

**Changes:**
- Detect “transition to socket activation” when the socket unit is present in the new configuration even if it is not currently active, and treat the service as socket-activated in that case.
- Reuse the computed “socket exists in new config” check to avoid repeating filesystem lookups.
- Add a NixOS test covering a transition from a non-socket-activated service to a socket-activated configuration, asserting the service is not started directly and activation happens on demand via the socket.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| `pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs` | Adjusts unit restart/start planning to avoid directly starting services that are becoming socket-activated in the new configuration. |
| `nixos/tests/switch-test.nix` | Adds coverage for switching to a configuration that introduces socket activation, validating correct unit start/stop behavior and on-demand activation. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/staging-nixos?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
