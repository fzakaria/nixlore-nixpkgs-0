From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] convertx: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:08 +0000
Message-ID: <589506.patch.5067250ff6cd@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/5067250ff6cd2f8a38e2874e3a0c2d9ab3754bbe
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/co/convertx/package.nix | 4 ++--
 pkgs/by-name/co/convertx/pin.json    | 3 +--
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/convertx/package.nix b/pkgs/by-name/co/convertx/package.nix
index c53f8325971f..613efc015073 100644
--- a/pkgs/by-name/co/convertx/package.nix
+++ b/pkgs/by-name/co/convertx/package.nix
@@ -57,7 +57,7 @@ let
     buildPhase = ''
       runHook preBuild
 
-      bun install --frozen-lockfile --no-progress
+      bun install --cpu="*" --os="*" --libc="*" --frozen-lockfile --no-progress
 
       runHook postBuild
     '';
@@ -71,7 +71,7 @@ let
       cp package.json $out/lib
     '';
 
-    outputHash = pin."${stdenvNoCC.system}";
+    outputHash = pin.nodeModulesHash;
     outputHashMode = "recursive";
   });
 in
diff --git a/pkgs/by-name/co/convertx/pin.json b/pkgs/by-name/co/convertx/pin.json
index 3c8aaedf5d9a..87f2e5b4f1f4 100644
--- a/pkgs/by-name/co/convertx/pin.json
+++ b/pkgs/by-name/co/convertx/pin.json
@@ -1,6 +1,5 @@
 {
   "version": "0.20.0",
   "srcHash": "sha256-B1a5X8/pxT2bBR+RVFxPZ2BjZeHcU9PQD2brhgCtUVs=",
-  "x86_64-linux": "sha256-lfMtAArs0S+kgjdrjnqGteBN5ltAvAQPqGx3Qjknd6w=",
-  "aarch64-linux": "sha256-On1fm/2H5OENYB63/maATApKKfiCiPTuug3N+r1mKYg="
+  "nodeModulesHash": "sha256-wNs6I1oHz4qWIJRWYra4e4EGDHuaCLRz81rPIFjFtfM="
 }
