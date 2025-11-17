From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Periodic merges failing repeatedly
Date: Mon, 17 Nov 2025 21:10:06 +0000
Message-ID: <462696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462696
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a few days the periodic merges are failing constantly with API errors:
- https://github.com/NixOS/nixpkgs/actions/workflows/periodic-merge-6h.yml
- https://github.com/NixOS/nixpkgs/actions/workflows/periodic-merge-24h.yml

@K900 has been playing a lot of retry-button-hitting, but hasn't been very successful, so far. However, he noted that doing the merge via `git` on the command line and then pushing always succeeded, so far.

We assume that the problem is on the GitHub API side. @NixOS/nixpkgs-core had a meeting with GitHub today and briefly discussed this - they will follow up on it later. The core team will have more details on that in their next update.

At the current state our best assumption is, that we're best off by switching from an API-based merge to checking out the repo, merging via git and then pushing. This would also make @alyssais happy, because we could merge fast-forward *when possible*, so we have potentially far fewer merge commits, when going through staging-next.

I currently don't have the bandwidth to work on it, but happy to review any work.

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462696
