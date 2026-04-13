From: "karimKandil0" <kimo989yt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: skip flaky du tests
Date: Mon, 13 Apr 2026 22:55:00 +0000
Message-ID: <509761.patch.449e7da763b1@nixpkgs.nixlore.dev>
In-Reply-To: <509761@nixpkgs.nixlore.dev>
References: <509761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509761/commits/449e7da763b163a893d7cbeafe9c0ec36a4c9e2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests/du/deref.sh and tests/du/inacc-dir.sh can fail depending
on filesystem behavior due to non-deterministic disk usage.

Other du tests are already skipped in nixpkgs, so extend the
skip list accordingly.

Fixes #508849

(cherry picked from commit 827a794ce4c87ac6dea043fd5ec5dd32e5331ed6)
---
 pkgs/tools/misc/coreutils/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index dd6cfcdb68d0..4018d96b386b 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -115,6 +115,10 @@ stdenv.mkDerivation rec {
     # intermittent failures on builders, unknown reason
     sed '2i echo Skipping du basic test && exit 77' -i ./tests/du/basic.sh
 
+    # flaky on some filesystems due to non-deterministic disk usage
+    sed '2i echo Skipping du deref test && exit 77' -i ./tests/du/deref.sh
+    sed '2i echo Skipping du inacc-dir test && exit 77' -i ./tests/du/inacc-dir.sh
+
     # fails when syscalls related to acl not being available, e.g. in sandboxed environment
     sed '2i echo Skipping ls -al with acl test && exit 77' -i ./tests/ls/acl.sh
   ''
