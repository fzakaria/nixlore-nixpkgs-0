From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/85] ci: add build
Date: Sun, 24 May 2026 16:40:20 +0000
Message-ID: <523674.patch.79a75cdbc2cc@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/79a75cdbc2cc3e5e482f0991c5436333708d3c6d
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitlab-ci.yml | 10 ++++++++++
 build.sh       | 11 +++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 .gitlab-ci.yml
 create mode 100644 build.sh

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
new file mode 100644
index 000000000000..6de5da596bbc
--- /dev/null
+++ b/.gitlab-ci.yml
@@ -0,0 +1,10 @@
+build:
+  tags:
+  - nix
+  script:
+    - bash build.sh
+  stage: build
+  artifacts:
+    paths:
+      - nixpkgs.tar.xz
+
diff --git a/build.sh b/build.sh
new file mode 100644
index 000000000000..dc5170e4c240
--- /dev/null
+++ b/build.sh
@@ -0,0 +1,11 @@
+#!/usr/bin/env bash
+
+# OUT=$(nix flake archive --json | grep "^{\"path\":\"/nix/store/[a-z0-9]*-source" -o | grep -o "/nix/store/.*" -o)
+# tar cf nixpkgs.tar.xz -C /nix/store "$(basename "$OUT")" --xz
+
+git worktree add clean HEAD
+mv .git /tmp -v
+tar cf nixpkgs.tar.xz clean --xz
+mv /tmp/.git . -v
+git worktree remove clean
+
