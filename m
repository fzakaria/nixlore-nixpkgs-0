From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github/labeler: do not auto-tag backports for backport
Date: Thu, 18 Dec 2025 22:16:22 +0000
Message-ID: <472196.patch.e30855a4d4bd@nixpkgs.nixlore.dev>
In-Reply-To: <472196@nixpkgs.nixlore.dev>
References: <472196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472196/commits/e30855a4d4bdd17e496f3d375064a181bc42d822
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. #472010, #472185
---
 .github/labeler-no-sync.yml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index bf06521c52f7..e79bcade7820 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -23,21 +23,23 @@
               - nixos/doc/**/*
 
 "backport release-25.05":
-  - any:
+  - all:
       - changed-files:
           - any-glob-to-any-file:
               - .github/actions/*
               - .github/workflows/*
               - ci/**/*.*
               - maintainers/github-teams.json
+      - base-branch: ['master']
 
 "backport release-25.11":
-  - any:
+  - all:
       - changed-files:
           - any-glob-to-any-file:
               - .github/actions/*
               - .github/workflows/*
               - ci/**/*.*
               - maintainers/github-teams.json
+      - base-branch: ['master']
 
 # keep-sorted end
