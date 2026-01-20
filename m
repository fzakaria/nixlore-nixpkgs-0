From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Tue, 20 Jan 2026 13:30:47 +0000
Message-ID: <480395.r3682209429@nixpkgs.nixlore.dev>
In-Reply-To: <480395@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#pullrequestreview-3682209429
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Security review complete. This PR properly isolates `ci/pinned.json` bump commits for versioned evaluations through cherry-picking onto the target branch.

**Security aspects reviewed:**
- Trust boundary maintained: cherry-pick only modifies `nixpkgs/untrusted`, preserving the trusted/untrusted separation
- Commit isolation prevents unrelated PR changes from affecting version matrix evaluation
- Multi-commit detection fails fast if >1 commit touches `ci/pinned.json`
- Cherry-pick failure handling calls `core.setFailed()` with clear error messaging
- No command injection, path traversal, or secret exposure risks
- Proper `permissions: {}` restrictions maintained

**Minor notes:**
- Typo on line 85 of `action.yml`: "Fetching out" → "Fetching"
- Rate limit logging before/after the commit API calls wasn't implemented per the review discussion, but the 50-commit cap provides reasonable protection

LGTM from a security perspective.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
