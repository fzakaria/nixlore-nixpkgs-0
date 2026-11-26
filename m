From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gpac: add patches for CVE-2026-103227, CVE-2026-108538, CVE-2026-124030, CVE-2026-124031, CVE-2026-128239 and CVE-2026-128240
Date: Thu, 26 Nov 2026 13:17:36 +0000
Message-ID: <593623.patch.7593196990f9@nixpkgs.nixlore.dev>
In-Reply-To: <593623@nixpkgs.nixlore.dev>
References: <593623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593623/commits/7593196990f91a9b152758c62833d4ebb212e5cb
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 5c6c844c6fb566c75f14340bc5a5f55f22084734)
---
 pkgs/by-name/gp/gpac/package.nix | 36 +++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 82ff4956b0e5..56b580dd6fd2 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cacert,
   gitUpdater,
   unstableGitUpdater,
@@ -47,6 +48,38 @@ let
       rev = "v${version}";
       hash = "sha256-L4GKXCFsKVxWXZJJeiAegXJySoS9+/V+/cuzEJEse+I=";
     };
+    patches = [
+      (fetchpatch2 {
+        name = "CVE-2026-103227.patch";
+        url = "https://github.com/gpac/gpac/commit/24e52d0a6001671ab61310105a24e2874e289a24.patch?full_index=1";
+        hash = "sha256-vh7Sb81W3lFHz8SJBfDTaMZyI6bpBLpB8oP39EpBp3o=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-124030.patch";
+        url = "https://github.com/gpac/gpac/commit/1359c4da9329cedceeb8fcfeab6d97e0927236e1.patch?full_index=1";
+        hash = "sha256-3W4jIehmw5WNavGJzYkulo8Oq8zna6uBc/k+1TrbuF8=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-124031.patch";
+        url = "https://github.com/gpac/gpac/commit/43a8329a90ae2907716b593cc3746458516c7c39.patch?full_index=1";
+        hash = "sha256-ZUzxhLe/vqCT1xuliJLXMF4q5hedYMmQQCppmy1ilAk=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-108538.patch";
+        url = "https://github.com/gpac/gpac/commit/563859e5f9f1640893267a7d4e0e185e81654734.patch?full_index=1";
+        hash = "sha256-L2WCfX0Ieue0+WY7Pu83wtM0REJa4mSxG8iQffQ/aIc=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-128239.patch";
+        url = "https://github.com/gpac/gpac/commit/6ef6bc65dd2b9d4c2e78806b9c122c549f82298a.patch?full_index=1";
+        hash = "sha256-PKBaD9IojN3PFAY6Ccqd9BGFKRPiv+I7RffcJYvywcE=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-128240.patch";
+        url = "https://github.com/gpac/gpac/commit/83585cafbb1292b075e3f59dcb4083706d724f35.patch?full_index=1";
+        hash = "sha256-osvBvF+DzRqx3mT32EXyVSd+mKS2pdszAeN9QcajtcQ=";
+      })
+    ];
     updateScript = gitUpdater {
       rev-prefix = "v";
       ignoredVersions = "^(abi|test)";
@@ -64,12 +97,13 @@ let
       tagFormat = "v*";
       tagPrefix = "v";
     };
+    patches = [ ];
   };
   channelToUse = if releaseChannel == "unstable" then unstable else stable;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpac";
-  inherit (channelToUse) version src;
+  inherit (channelToUse) version src patches;
 
   nativeBuildInputs = [
     pkg-config
