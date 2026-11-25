From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24,nodejs_26: fix build with shared hdrhistogram_c
Date: Wed, 25 Nov 2026 13:32:54 +0000
Message-ID: <593069.patch.e7506c35c4ec@nixpkgs.nixlore.dev>
In-Reply-To: <593069@nixpkgs.nixlore.dev>
References: <593069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593069/commits/e7506c35c4ec75ccfbb3927d702f0005c2aefb8c
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v24.nix | 7 +++++++
 pkgs/development/web/nodejs/v26.nix | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 31b7342245fb..cf8df7d1fc2d 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -49,6 +49,13 @@ buildNodejs {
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
index 28645f92e2c7..a4c03ee01448 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -49,6 +49,13 @@ buildNodejs {
 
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
