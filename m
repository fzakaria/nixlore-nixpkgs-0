From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24,nodejs_26: fix build with shared hdrhistogram_c
Date: Tue, 01 Dec 2026 00:03:34 +0000
Message-ID: <595868.patch.894b0579ecb7@nixpkgs.nixlore.dev>
In-Reply-To: <595868@nixpkgs.nixlore.dev>
References: <595868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595868/commits/894b0579ecb7b7ffb9c5b536e0458a1f4632912f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7506c35c4ec75ccfbb3927d702f0005c2aefb8c)
---
 pkgs/development/web/nodejs/v24.nix | 7 +++++++
 pkgs/development/web/nodejs/v26.nix | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 803314479a2f..e1086cd197e0 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -55,6 +55,13 @@ buildNodejs {
       ./use-correct-env-in-tests.patch
       ./bin-sh-node-run-v22.patch
       ./use-nix-codesign.patch
+
+      # TODO: remove once upstream has caught up with updated histogram support
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/9f57d91e42c7400cf0a5d22ea2aface1e9077531.patch?full_index=1";
+        hash = "sha256-9mDytOz3MLHr/yUMmGELN6lp4PWrq5KqpfjyYejYjBQ=";
+        excludes = [ "deps/*" ];
+      })
     ]
     ++ gypPatches
     ++ lib.optionals (!stdenv.buildPlatform.isDarwin) [
diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index f156039675f7..4e1f703d79ec 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -68,6 +68,13 @@ buildNodejs {
 
       # TODO: remove once https://github.com/nodejs/node/pull/66735 in included in a release
       ./gtest-integration-fix.patch
+
+      # TODO: remove once upstream has caught up with updated histogram support
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/9f57d91e42c7400cf0a5d22ea2aface1e9077531.patch?full_index=1";
+        hash = "sha256-9mDytOz3MLHr/yUMmGELN6lp4PWrq5KqpfjyYejYjBQ=";
+        excludes = [ "deps/*" ];
+      })
     ]
     ++ gypPatches;
 }
