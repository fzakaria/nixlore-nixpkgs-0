From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/periodic-merges: integrate with staging-26.11
Date: Mon, 16 Nov 2026 08:48:12 +0000
Message-ID: <588933.patch.6376d5adb202@nixpkgs.nixlore.dev>
In-Reply-To: <588933@nixpkgs.nixlore.dev>
References: <588933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588933/commits/6376d5adb20293260fcf78e7f8315f134563b333
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now this uses `master` as root before branch-off.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit df6ad6c0bf6602a11cb45ca7d1686f6ba4269b37)
---
 .github/workflows/periodic-merge-24h.yml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index c6e31f737b6e..5196891274a2 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -37,6 +37,10 @@ jobs:
             into: staging-26.05
           - from: release-26.05
             into: staging-nixos-26.05
+          - from: master
+            into: staging-next-26.11
+          - from: staging-next-26.11
+            into: staging-26.11
           - name: merge-base(master,staging) → haskell-updates
             from: master staging
             into: haskell-updates
