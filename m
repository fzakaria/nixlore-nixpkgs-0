From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/pr: run in pull_request context to test actions/get-merge-commit
Date: Sun, 10 Aug 2025 14:29:45 +0000
Message-ID: <432538.patch.6275050154dd@nixpkgs.nixlore.dev>
In-Reply-To: <432538@nixpkgs.nixlore.dev>
References: <432538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432538/commits/6275050154ddc3a1da600ea2298371dd94496470
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This must run in the pull_request context, otherwise changes to the
actions are not tested.

(cherry picked from commit a2a9984ed95a5a008ad1f176044d9da9c1d955a3)
---
 .github/workflows/pr.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
index d3a6d2a56a82..117551bb49e3 100644
--- a/.github/workflows/pr.yml
+++ b/.github/workflows/pr.yml
@@ -3,6 +3,7 @@ name: PR
 on:
   pull_request:
     paths:
+      - .github/actions/get-merge-commit/action.yml
       - .github/workflows/build.yml
       - .github/workflows/check.yml
       - .github/workflows/eval.yml
