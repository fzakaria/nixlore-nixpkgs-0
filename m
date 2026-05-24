From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/85] Revert "ci: add matrix for macos and nix runner tags"
Date: Sun, 24 May 2026 16:40:42 +0000
Message-ID: <523674.patch.976d48738a18@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/976d48738a18fed91867d08663f63320e8d22813
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9e54afff22bf2ce7841e56055f327898dea7f96d.
---
 .gitlab-ci.yml | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 7cd4062ec43a..2b60f687a2fc 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -1,7 +1,7 @@
 build:
   timeout: 10h
   tags:
-    - ${RUNNER_TAG}
+  - nix
   script:
     - bash build.sh
     - bash xzar-install.sh
@@ -10,7 +10,4 @@ build:
   artifacts:
     paths:
       - nixpkgs.tar.xz
-  parallel:
-    matrix:
-      - RUNNER_TAG: [macos, nix]
 
