From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuned: 2.25.1 -> 2.26.0
Date: Tue, 02 Sep 2025 21:58:43 +0000
Message-ID: <439730.patch.96339f4520ba@nixpkgs.nixlore.dev>
In-Reply-To: <439730@nixpkgs.nixlore.dev>
References: <439730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439730/commits/96339f4520ba5ffeb6c1ec9702174b7f6f185eb6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/redhat-performance/tuned/compare/v2.25.1...v2.26.0

Changelog: https://github.com/redhat-performance/tuned/releases/tag/v2.26.0
(cherry picked from commit 2bafc40b52729cdae8da2ba7565104adeb387480)
---
 pkgs/by-name/tu/tuned/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tu/tuned/package.nix b/pkgs/by-name/tu/tuned/package.nix
index be327670daf8..d58ab8cbf71c 100644
--- a/pkgs/by-name/tu/tuned/package.nix
+++ b/pkgs/by-name/tu/tuned/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuned";
-  version = "2.25.1";
+  version = "2.26.0";
 
   outputs = [
     "out"
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "redhat-performance";
     repo = "tuned";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MMyYMgdvoAIeLCqUZMoQYsYYbgkXku47nZWq2aowPFg=";
+    hash = "sha256-tqr8o4rRhN75hXCdsIhFedfWvicmlIFuZjBNKLQgimQ=";
   };
 
   patches = [
@@ -82,15 +82,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   makeFlags = [
+    "DESTDIR=${placeholder "out"}"
     "PREFIX="
 
-    "DATADIR=/share"
-    "DESTDIR=${placeholder "out"}"
-    "KERNELINSTALLHOOKDIR=/lib/kernel/install.d"
     "PYTHON=${lib.getExe python3Packages.python}"
     "PYTHON_SITELIB=/${python3Packages.python.sitePackages}"
     "TMPFILESDIR=/lib/tmpfiles.d"
-    "TUNED_PROFILESDIR=/lib/tuned/profile"
     "UNITDIR=/lib/systemd/system"
   ];
 
