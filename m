From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: fetch patch for test_create_child_environment test
Date: Sat, 17 Oct 2026 04:18:51 +0000
Message-ID: <575119.patch.c23483c951ce@nixpkgs.nixlore.dev>
In-Reply-To: <575119@nixpkgs.nixlore.dev>
References: <575119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575119/commits/c23483c951ce0dc76086cce8f7b52308334b403b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18c4cf34c44de7f7ee9398faf5b85abf2320bf5f)
---
 pkgs/by-name/li/libarchive/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index 15483e1357de..930b89d590f7 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   acl,
   attr,
   autoreconfHook,
@@ -41,6 +42,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-B2leEyMwSy7YSEMKSTsgfeBbKo4kOQPU0ME0XWuZMik=";
   };
 
+  patches = [
+    # fixes test_create_child_environment test
+    # https://github.com/libarchive/libarchive/issues/3676
+    # https://github.com/libarchive/libarchive/pull/3677
+    (fetchpatch {
+      name = "archive-read-fix-large-child-environment-test.patch";
+      url = "https://github.com/libarchive/libarchive/commit/28d2900e51b6d20f22d3a74eca6ddac5939ef104.patch";
+      hash = "sha256-4vL54mn8iblIMB7i46nSDc/CXl2eyrZ43Tj+QOgC4mk=";
+    })
+  ];
+
   outputs = [
     "out"
     "lib"
