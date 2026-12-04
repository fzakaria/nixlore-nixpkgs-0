From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] nodejs_24,nodejs_26: fix build with shared hdrhistogram_c
Date: Fri, 04 Dec 2026 11:45:23 +0000
Message-ID: <597473.patch.655754b3142e@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/655754b3142ec585cc0c7f1f5aad479485b17a22
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114523.Sh3CGvQcIMKI6a3IEGgkSWMG8b4B6sY3my8nr8AgvY4@z>

(cherry picked from commit e7506c35c4ec75ccfbb3927d702f0005c2aefb8c)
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
index 8d2e46792667..dcc0fca5763a 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -43,6 +43,13 @@ buildNodejs {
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
     ++ gypPatches;
 }
