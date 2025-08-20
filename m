From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] workflows/codeowners: split comment for each job
Date: Wed, 20 Aug 2025 15:16:17 +0000
Message-ID: <435298.patch.f27f68194ac7@nixpkgs.nixlore.dev>
In-Reply-To: <435298@nixpkgs.nixlore.dev>
References: <435298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435298/commits/f27f68194ac7e70bd21ecc2799a82feeb1d6dbc6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows splitting the workflow file in the next step.

(cherry picked from commit 368a2d6254b33fd0a583db479fbfeb17eda4459e)
---
 .github/workflows/codeowners-v2.yml | 43 ++++++++++++++---------------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/.github/workflows/codeowners-v2.yml b/.github/workflows/codeowners-v2.yml
index e8786805397f..a6a19c2e0b99 100644
--- a/.github/workflows/codeowners-v2.yml
+++ b/.github/workflows/codeowners-v2.yml
@@ -1,25 +1,3 @@
-# This workflow depends on two GitHub Apps with the following permissions:
-# - For checking code owners:
-#   - Permissions:
-#     - Repository > Administration: read-only
-#     - Organization > Members: read-only
-#   - Install App on this repository, setting these variables:
-#     - OWNER_RO_APP_ID (variable)
-#     - OWNER_RO_APP_PRIVATE_KEY (secret)
-# - For requesting code owners:
-#   - Permissions:
-#     - Repository > Administration: read-only
-#     - Organization > Members: read-only
-#     - Repository > Pull Requests: read-write
-#   - Install App on this repository, setting these variables:
-#     - OWNER_APP_ID (variable)
-#     - OWNER_APP_PRIVATE_KEY (secret)
-#
-# This split is done because checking code owners requires handling untrusted PR input,
-# while requesting code owners requires PR write access, and those shouldn't be mixed.
-#
-# Note that the latter is also used for ./eval.yml requesting reviewers.
-
 name: Codeowners v2
 
 on:
@@ -40,7 +18,16 @@ defaults:
     shell: bash
 
 jobs:
-  # Check that code owners is valid
+  # For checking code owners, this job depends on a GitHub App with the following permissions:
+  # - Permissions:
+  #   - Repository > Administration: read-only
+  #   - Organization > Members: read-only
+  # - Install App on this repository, setting these variables:
+  #   - OWNER_RO_APP_ID (variable)
+  #   - OWNER_RO_APP_PRIVATE_KEY (secret)
+  #
+  # This should not use the same app as the job to request reviewers, because this job requires
+  # handling untrusted PR input.
   check:
     name: Check
     runs-on: ubuntu-24.04-arm
@@ -101,6 +88,16 @@ jobs:
         run: gh api /rate_limit | jq
 
   # Request reviews from code owners
+  # For requesting code owners, this job depends on a GitHub App with the following permissions:
+  # - Permissions:
+  #   - Repository > Administration: read-only
+  #   - Organization > Members: read-only
+  #   - Repository > Pull Requests: read-write
+  # - Install App on this repository, setting these variables:
+  #   - OWNER_APP_ID (variable)
+  #   - OWNER_APP_PRIVATE_KEY (secret)
+  #
+  # Note that this app is also used for ./eval.yml requesting reviewers.
   request:
     name: Request
     runs-on: ubuntu-24.04-arm
