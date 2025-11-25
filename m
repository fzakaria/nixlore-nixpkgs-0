From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/merge-group: make check & build required
Date: Tue, 25 Nov 2025 17:32:54 +0000
Message-ID: <464997.patch.a75f6101f33f@nixpkgs.nixlore.dev>
In-Reply-To: <464997@nixpkgs.nixlore.dev>
References: <464997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464997/commits/a75f6101f33f7a2a70f25a8d48ad877a97278154
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These jobs were recently introduced into the merge queue - but I forgot
to make them actually required. They sometimes fail - but the PR is
still merged. Dumb.

(cherry picked from commit 2dd1eca32b17556fcccec3a396c00e858d5235a0)
---
 .github/workflows/merge-group.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
index 277d9c268825..3bcb0891b145 100644
--- a/.github/workflows/merge-group.yml
+++ b/.github/workflows/merge-group.yml
@@ -111,8 +111,10 @@ jobs:
     if: github.event_name != 'pull_request' && always()
     # Modify this list to add or remove jobs from required status checks.
     needs:
+      - check
       - lint
       - eval
+      - build
     runs-on: ubuntu-slim
     permissions:
       statuses: write
