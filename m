From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/85] ci: add matrix for macos and nix runner tags
Date: Sun, 24 May 2026 16:40:41 +0000
Message-ID: <523674.patch.8a4bc669cdcf@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/8a4bc669cdcf0925151a7fb25383d2f79621d312
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 .gitlab-ci.yml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 2b60f687a2fc..7cd4062ec43a 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -1,7 +1,7 @@
 build:
   timeout: 10h
   tags:
-  - nix
+    - ${RUNNER_TAG}
   script:
     - bash build.sh
     - bash xzar-install.sh
@@ -10,4 +10,7 @@ build:
   artifacts:
     paths:
       - nixpkgs.tar.xz
+  parallel:
+    matrix:
+      - RUNNER_TAG: [macos, nix]
 
