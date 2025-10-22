From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] workflows/prepare: retry automatically
Date: Wed, 22 Oct 2025 11:34:36 +0000
Message-ID: <454527.patch.8edb1fc3c2b2@nixpkgs.nixlore.dev>
In-Reply-To: <454527@nixpkgs.nixlore.dev>
References: <454527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454527/commits/8edb1fc3c2b2dfdf212e0e32d1efe2e2bf47e723
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have seen API errors in the prepare scripts frequently the last
couple of days. A quick fix should be to retry these requests.
---
 .github/workflows/pr.yml   | 1 +
 .github/workflows/test.yml | 1 +
 2 files changed, 2 insertions(+)

diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
index 9f4a2ba4d0b4..d443d68cdad9 100644
--- a/.github/workflows/pr.yml
+++ b/.github/workflows/pr.yml
@@ -40,6 +40,7 @@ jobs:
       - id: prepare
         uses: actions/github-script@ed597411d8f924073f98dfc5c65a23a2325f34cd # v8.0.0
         with:
+          retries: 3
           script: |
             require('./ci/github-script/prepare.js')({
               github,
diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index 0d5f20e3b57b..4431e89954f3 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -27,6 +27,7 @@ jobs:
       - id: prepare
         uses: actions/github-script@ed597411d8f924073f98dfc5c65a23a2325f34cd # v8.0.0
         with:
+          retries: 3
           script: |
             require('./ci/github-script/prepare.js')({
               github,
