From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/85] feat. own artifact per os
Date: Sun, 24 May 2026 16:40:47 +0000
Message-ID: <523674.patch.3c83470a41e5@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/3c83470a41e5224bb22a9ac1fef88f348d1d7a9a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitlab-ci.yml | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 272c02078993..09de86e010a2 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -1,4 +1,4 @@
-build:
+build_x86_64-linux:
   timeout: 10h
   tags:
   - nix
@@ -11,11 +11,16 @@ build:
     paths:
       - nixpkgs.tar.xz
 
-build_mac:
+build_aarch64-darwin:
   timeout: 10h
   tags:
   - macos
   script:
+    - 'nix profile install nixpkgs#gnutar'
+    - bash build.sh
     - bash xzar-install.sh
     - bash xzar.sh
   stage: build
+  artifacts:
+    paths:
+      - nixpkgs.tar.xz
