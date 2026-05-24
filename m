From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] darwin.libresolv: 93 -> 96
Date: Sun, 24 May 2026 18:36:21 +0000
Message-ID: <523715.patch.e2b0135e61e4@nixpkgs.nixlore.dev>
In-Reply-To: <523715@nixpkgs.nixlore.dev>
References: <523715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523715/commits/e2b0135e61e415e1a73309b84e7a96bd9abe1f28
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/libresolv/compare/libresolv-93...libresolv-96
(cherry picked from commit 11e16349972656869ac34c91b73ea50fecb82f17)
---
 pkgs/os-specific/darwin/by-name/li/libresolv/package.nix | 9 ++++++---
 pkgs/os-specific/darwin/sourceRelease/versions.json      | 4 ++--
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix b/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix
index 6e8cf1f8e394..f38797fd2ce9 100644
--- a/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix
+++ b/pkgs/os-specific/darwin/by-name/li/libresolv/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchFromGitHub,
   mkAppleDerivation,
   sourceRelease,
   stdenvNoCC,
@@ -23,8 +22,12 @@ let
         '${dyld}/include/mach-o/dyld_priv.h'
 
       substituteInPlace "$out/include/mach-o/dyld_priv.h" \
-        --replace-fail ', bridgeos(3.0)' "" \
-        --replace-fail '//@VERSION_DEFS@' 'const dyld_build_version_t dyld_2024_SU_E_os_versions = { 1 /* macOS */, 150400 };'
+        --replace-fail ', bridgeos(3.0)' ""
+
+      cat <<EOF > "$out/include/mach-o/dyld_version_defines.h"
+      #pragma once
+      const dyld_build_version_t dyld_2024_SU_E_os_versions = { 1 /* macOS */, 150400 };
+      EOF
     '';
   };
 in
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index 63ca1def35c4..e77862dd91a3 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -216,8 +216,8 @@
     "version": "539.100.4"
   },
   "libresolv": {
-    "hash": "sha256-SDdF7foz8DFUXmXEznwusNMkXFHrPkdLWQM8xfxb0gc=",
-    "version": "93"
+    "hash": "sha256-MAfzoyww1UK0o5TJ7XI4A9vi1T09Nz6Yb9iMrS/wX78=",
+    "version": "96"
   },
   "libutil": {
     "hash": "sha256-64+1CIRpYBon7skJRKdaXcxucPh9GrhAbUERhL2PLXA=",
