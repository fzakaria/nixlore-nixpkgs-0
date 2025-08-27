From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xrootd: 5.8.1 -> 5.8.4
Date: Wed, 27 Aug 2025 23:17:18 +0000
Message-ID: <437710.patch.02f79d8431fb@nixpkgs.nixlore.dev>
In-Reply-To: <437710@nixpkgs.nixlore.dev>
References: <437710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437710/commits/02f79d8431fb433b15540b332ba3a5c9f9656241
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: xrootd/xrootd@v5.8.1...v5.8.4

Changelog: https://github.com/xrootd/xrootd/releases/tag/v5.8.4
---
 pkgs/by-name/xr/xrootd/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
index 1abd4af15106..6efafad9a8f3 100644
--- a/pkgs/by-name/xr/xrootd/package.nix
+++ b/pkgs/by-name/xr/xrootd/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   callPackage,
   fetchFromGitHub,
+  fetchpatch2,
   davix,
   cmake,
   gtest,
@@ -30,16 +31,25 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xrootd";
-  version = "5.8.1";
+  version = "5.8.4";
 
   src = fetchFromGitHub {
     owner = "xrootd";
     repo = "xrootd";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-zeyg/VdzcWbMXuCE1RELiyGg9mytfpNfIa911BwqqIA=";
+    hash = "sha256-r0wXAlm+K6TE6189QyZL/k3q5IKlouSBKWzWXz1Tws4=";
   };
 
+  patches = [
+    # Downgrade -Wnull-dereference from error to warning
+    # Should be removed in the release after next
+    (fetchpatch2 {
+      url = "https://github.com/xrootd/xrootd/commit/135b33b9631891219889fcaad449a4efb5e77d95.patch";
+      hash = "sha256-t6Cy2XWp3B+sbMBxLhsh3WjQlXg4Tb7fF+rGGgYollU=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs genversion.sh
     substituteInPlace cmake/XRootDConfig.cmake.in \
