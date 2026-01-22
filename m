From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] github/labeler: do not auto-tag backports for backport
Date: Thu, 22 Jan 2026 04:32:03 +0000
Message-ID: <482540.patch.46cb8ecae43c@nixpkgs.nixlore.dev>
In-Reply-To: <482540@nixpkgs.nixlore.dev>
References: <482540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482540/commits/46cb8ecae43c8d01a11a9eef0f37add94ac6a621
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. #472010, #472185

(cherry picked from commit e30855a4d4bdd17e496f3d375064a181bc42d822)
---
 .github/labeler-no-sync.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index a603c3c086de..279668b1e47b 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -23,12 +23,13 @@
               - nixos/doc/**/*
 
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
