From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI rebuild guard should use a blocking review
Date: Sat, 04 Apr 2026 14:32:23 +0000
Message-ID: <506642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506642
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, targeting the wrong branch for the rebuild count is a hard CI failure that prevents merging without bypassing the checks. But this is a bad situation: there is a judgement call involved in how many rebuilds are too much, e.g. we can stomach more rebuilds for critical security fixes, and in some cases, like merging in a NixOS tests rebuild along with a `staging-next` merge, it adds essentially zero builds.

We'll always have some potential situations that require bypassing checks - e.g. when CI breaks - and there'll always be people who can do that (org owners, repo admins, and surely e.g. security, CI, infra teams and those who drive the staging process make sense to keep it long-term). But having circumstances where nothing is broken but we need to bypass checks anyway encourages normalization of deviance and keeps us further away from a world where we can increase assurances by enforcing the checks for most committers.

You could argue that the people who tend to merge such PRs overlap heavily with those who would keep the bypass anyway, but it still risks other checks being accidentally bypassed, and we surely trust committers enough to let them make an informed decision about whether to merge large rebuilds - at most it delays channel bumps and there are plenty of people who can cancel rebuilds and revert if required.

Therefore I think we should treat this like the cherry-pick check: leave a blocking review that committers can dismiss with a rationale, to prevent accidental merges, but don't fail CI.

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506642
