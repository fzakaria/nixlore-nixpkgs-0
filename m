From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] github/labeler: auto-tag backports for labeler
Date: Thu, 22 Jan 2026 04:32:04 +0000
Message-ID: <482540.patch.81b3a928563e@nixpkgs.nixlore.dev>
In-Reply-To: <482540@nixpkgs.nixlore.dev>
References: <482540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482540/commits/81b3a928563e322941918f6b139787bb4103f91b
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The labeler reads its config from the PR's base branch. Therefore, its
config files need to be kept in sync across development branches, like
other CI files.

(cherry picked from commit 20ab35ae0cf1517124e9d490c1d25838e31483c7)
---
 .github/labeler-no-sync.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 279668b1e47b..1cb675a2a57b 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -28,6 +28,7 @@
           - any-glob-to-any-file:
               - .github/actions/*
               - .github/workflows/*
+              - .github/labeler*.yml
               - ci/**/*.*
               - maintainers/github-teams.json
       - base-branch: ['master']
