From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ec2-metadata-fetcher: fail instead of fetch with invalid token
Date: Sun, 02 Aug 2026 07:39:03 +0000
Message-ID: <547362.r4837656428@nixpkgs.nixlore.dev>
In-Reply-To: <547362@nixpkgs.nixlore.dev>
References: <547362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547362#pullrequestreview-4837656428
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Improves the NixOS EC2 metadata fetcher to avoid silently succeeding when IMDSv2 authentication is failing, ensuring early-boot user-data isn’t skipped without an observable failure signal.

**Changes:**
- Re-acquires a fresh IMDSv2 token between validation retries to recover from transient “bad token” scenarios.
- Exits non-zero when IMDS validation never succeeds, instead of attempting known-to-fail metadata fetches and exiting 0.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
