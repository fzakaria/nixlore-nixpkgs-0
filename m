From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] workflows/test: trigger on some github-scripts as well
Date: Sat, 01 Nov 2025 15:02:09 +0000
Message-ID: <457557.patch.7ab73b8a64ff@nixpkgs.nixlore.dev>
In-Reply-To: <457557@nixpkgs.nixlore.dev>
References: <457557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457557/commits/7ab73b8a64ff054af2fc2a55ba8c36cdf49b5f3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in these files can easily cause the Test workflow to break, so
they should be tested as well.

(cherry picked from commit 77a3b006cd6154ab2c3590c1d8229669e9f66265)
---
 .github/workflows/test.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index f938ea5f64b1..8c0451a54754 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -66,6 +66,9 @@ jobs:
               '.github/workflows/pull-request-target.yml',
               '.github/workflows/reviewers.yml',
               '.github/workflows/test.yml',
+              'ci/github-script/bot.js',
+              'ci/github-script/merge.js',
+              'ci/github-script/withRateLimit.js',
             ].includes(file))) core.setOutput('pr', true)
 
   merge-group:
