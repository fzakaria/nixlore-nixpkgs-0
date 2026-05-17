From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: node_modules outputHash unchanged from 1.15.3 in PR #521356 (1.15.4)
Date: Sun, 17 May 2026 22:09:01 +0000
Message-ID: <521386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521386
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Observation

During the opencode package upgrade PR #521356 (1.15.3 -> 1.15.4), the `node_modules` outputHash was identical between versions:

| Version | node_modules outputHash |
|---------|----------------------|
| 1.15.3 | `sha256-O6czNd9n6b0TTIsPseZn9qOlxsPzRTrePu3L6gM13oM=` |
| 1.15.4 | `sha256-O6czNd9n6b0TTIsPseZn9qOlxsPzRTrePu3L6gM13oM=` |

This means the npm dependency tree did not change between releases, which is somewhat unusual. The PR commit message and description note this for reviewer awareness.

## Suggestion

When the `prefetch-npm-deps` outputHash does not change across a version bump, consider documenting it in the commit message so reviewers know dependencies were verified as unchanged.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521386
