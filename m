From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] util-linux: only add updateScript for non-minimal build
Date: Sun, 19 Apr 2026 19:33:33 +0000
Message-ID: <511530.patch.11593bc1c60f@nixpkgs.nixlore.dev>
In-Reply-To: <511530@nixpkgs.nixlore.dev>
References: <511530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511530/commits/11593bc1c60f96d4e4edc53a3c49abee24b6b65a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We choose the non-minimal build because minimal encompasses libuuid and
util-linuxMinimal.
---
 pkgs/by-name/ut/util-linux/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 0751a15cfbc3..aef6ace7f00b 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -213,13 +213,6 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = false; # "For development purpose only. Don't execute on production system!"
 
   passthru = {
-    updateScript = gitUpdater {
-      # No nicer place to find latest release.
-      url = "https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git";
-      rev-prefix = "v";
-      ignoredVersions = "(-rc).*";
-    };
-
     # encode upstream assumption to be used in man-db
     # https://github.com/util-linux/util-linux/commit/8886d84e25a457702b45194d69a47313f76dc6bc
     hasCol = stdenv.hostPlatform.libc == "glibc";
@@ -227,6 +220,14 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       inherit (nixosTests) pam-lastlog;
     };
+  }
+  // lib.optionalAttrs (!isMinimal) {
+    updateScript = gitUpdater {
+      # No nicer place to find latest release.
+      url = "https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git";
+      rev-prefix = "v";
+      ignoredVersions = "(-rc|-start|-devel).*";
+    };
   };
 
   meta = {
