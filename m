From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: allow AF_UNIX when log.file=="syslog"
Date: Tue, 16 Jun 2026 00:34:11 +0000
Message-ID: <532141.r4502334761@nixpkgs.nixlore.dev>
In-Reply-To: <532141@nixpkgs.nixlore.dev>
References: <532141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532141#pullrequestreview-4502334761
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Enables AdGuard Home to log to syslog under NixOS hardening by permitting `AF_UNIX` when `settings.log.file = "syslog"`, and adds a basic NixOS test scenario for that configuration.

**Changes:**
- Add a new NixOS test node that configures AdGuard Home to log to syslog.
- Extend `RestrictAddressFamilies` to include `AF_UNIX` when syslog logging is enabled.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| nixos/tests/adguardhome.nix | Adds a new VM configuration/subtest for `settings.log.file = "syslog"`. |
| nixos/modules/services/networking/adguardhome.nix | Conditionally permits `AF_UNIX` to allow connecting to `/dev/log` when syslog is used. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
