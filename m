From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/periodic-merges: integrate with staging-26.05
Date: Mon, 11 May 2026 12:20:24 +0000
Message-ID: <519019.patch.61ec2226b33a@nixpkgs.nixlore.dev>
In-Reply-To: <519019@nixpkgs.nixlore.dev>
References: <519019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519019/commits/61ec2226b33a90b0f65fc473d70755d49a83d1b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now this uses `master` as root before branch-off.

(cherry picked from commit d6dbfa193f93d9046eb6710a18a2b9ffedfe0d46)
---
 .github/workflows/periodic-merge-24h.yml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index c80f3212ed21..696089df9bc2 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -35,6 +35,10 @@ jobs:
             into: staging-next-25.11
           - from: staging-next-25.11
             into: staging-25.11
+          - from: master
+            into: staging-next-26.05
+          - from: staging-next-26.05
+            into: staging-26.05
           - name: merge-base(master,staging) → haskell-updates
             from: master staging
             into: haskell-updates
