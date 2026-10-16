From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: fetch patch for test_create_child_environment test
Date: Fri, 16 Oct 2026 21:04:57 +0000
Message-ID: <574984.patch.18c4cf34c44d@nixpkgs.nixlore.dev>
In-Reply-To: <574984@nixpkgs.nixlore.dev>
References: <574984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574984/commits/18c4cf34c44de7f7ee9398faf5b85abf2320bf5f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libarchive/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index 54fea936f47b..ea9e51887fbe 100644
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
