From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl: fix cross compilation from Darwin
Date: Tue, 25 Aug 2026 01:34:46 +0000
Message-ID: <556278.patch.77ca36154467@nixpkgs.nixlore.dev>
In-Reply-To: <556278@nixpkgs.nixlore.dev>
References: <556278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556278/commits/77ca3615446705a92b40467c3a9722c3a67e8bf5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 3e1d01c595bd..e19c471d6065 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "/usr/lib/zoneinfo" "" \
       --replace "/usr/local/etc/zoneinfo" ""
   ''
+  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    substituteInPlace unix/configure unix/configure.in \
+      --replace-fail '`uname -s`' '${stdenv.hostPlatform.uname.system}'
+  ''
   # A shared Cygwin build tries to configure the windows build system
   # to separately build these DLLs so it can load them later. That's
   # not gonna work for us --- in Nixpkgs this would need to be a
@@ -114,7 +118,13 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags =
     lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
       # TODO make this unconditional
-      "tcl_cv_sys_version=${stdenv.hostPlatform.uname.system}"
+      # tcl_cv_sys_version is intended to be set to `$(uname -s)-$(uname -r)`.
+      "tcl_cv_sys_version=${
+        lib.concatStringsSep "-" [
+          stdenv.hostPlatform.uname.system
+          (lib.optionalString (stdenv.hostPlatform.uname.release != null) stdenv.hostPlatform.uname.release)
+        ]
+      }"
     ]
     ++ lib.optionals (lib.versionOlder version "9.0") [
       # Unlike the two `versionOlder` gates below, this one is real: enabled
