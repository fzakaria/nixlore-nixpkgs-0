From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github: Add release-26.05 CI config
Date: Sun, 24 May 2026 16:03:01 +0000
Message-ID: <523661.patch.f19be5955a0b@nixpkgs.nixlore.dev>
In-Reply-To: <523661@nixpkgs.nixlore.dev>
References: <523661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523661/commits/f19be5955a0b8d95da187bca9f601b8d9de8b968
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41a5348c155a7a521ef782716317d9481a98908e)
---
 .github/labeler-no-sync.yml              | 11 +++++++++++
 .github/workflows/periodic-merge-24h.yml |  2 +-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 6bdfd28328a3..77d09a0ef8c0 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -33,4 +33,15 @@
               - maintainers/github-teams.json
       - base-branch: ['master']
 
+"backport release-26.05":
+  - all:
+      - changed-files:
+          - any-glob-to-any-file:
+              - .github/actions/**/*
+              - .github/workflows/*
+              - .github/labeler*.yml
+              - ci/**/*.*
+              - maintainers/github-teams.json
+      - base-branch: ['master']
+
 # keep-sorted end
diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index 696089df9bc2..0455c9f5a5e1 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -35,7 +35,7 @@ jobs:
             into: staging-next-25.11
           - from: staging-next-25.11
             into: staging-25.11
-          - from: master
+          - from: release-26.05
             into: staging-next-26.05
           - from: staging-next-26.05
             into: staging-26.05
