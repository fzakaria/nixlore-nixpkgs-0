From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] workflows/backport: allow fork PR checkout with actions/checkout v7
Date: Fri, 02 Oct 2026 13:30:57 +0000
Message-ID: <569452.patch.4945a1321e8c@nixpkgs.nixlore.dev>
In-Reply-To: <569452@nixpkgs.nixlore.dev>
References: <569452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569452/commits/4945a1321e8c1862c1e1cd616902807e3312f5e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actions/checkout v7 refuses to check out fork PR commits from
pull_request_target workflows unless allow-unsafe-pr-checkout is set.
The backport job checks out the merged PR's head to cherry-pick it,
which broke after #545205 and led to the revert in #546423.

The PR is already merged and its commits are only handled by git,
never executed, so opting in is safe.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 6f7123756191ca4feb81b0bbe0c74a02559d6b42)
---
 .github/workflows/backport.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index 157708e03634..e2ea3d07142c 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -43,6 +43,9 @@ jobs:
           sparse-checkout: .
           token: ${{ steps.app-token.outputs.token }}
           persist-credentials: true
+          # The PR is already merged, and its commits are only cherry-picked by
+          # git, never executed, so checking out fork PR commits is safe here.
+          allow-unsafe-pr-checkout: true
 
       - name: Log current API rate limits
         env:
