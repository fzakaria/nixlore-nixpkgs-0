From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] mailutils: 3.19 -> 3.21
Date: Mon, 23 Mar 2026 23:44:32 +0000
Message-ID: <502861.patch.fa7d824ccb82@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/fa7d824ccb821c3bef7669f97241ff10329c1669
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.savannah.gnu.org/cgit/mailutils.git/tree/NEWS

- Remove format string patch (now upstream per commit 9379ec9e)
- Use nss_wrapper during tests to fix the nix sandbox's /etc/passwd
  which has literal quotes around the home directory field, causing
  imap4d's new mu_homedir_assert (3.21) to fail stat() on '"/build"'
---
 pkgs/by-name/ma/mailutils/package.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
index f0d30309ee90..10e2b3c8b142 100644
--- a/pkgs/by-name/ma/mailutils/package.nix
+++ b/pkgs/by-name/ma/mailutils/package.nix
@@ -25,6 +25,7 @@
   system-sendmail,
   libxcrypt,
   mkpasswd,
+  nss_wrapper,
 
   pythonSupport ? true,
   guileSupport ? true,
@@ -32,11 +33,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mailutils";
-  version = "3.19";
+  version = "3.21";
 
   src = fetchurl {
     url = "mirror://gnu/mailutils/mailutils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-UCMNIANsW4rYyWsNmWF38fEz+6THx+O0YtOe6zCEn0U=";
+    hash = "sha256-5Hwe3GmbjWZ1/bx32zqEroN/GOHyCU/inUi7WKl+9ek=";
   };
 
   separateDebugInfo = true;
@@ -82,11 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://lists.gnu.org/archive/html/bug-mailutils/2020-11/txtiNjqcNpqOk.txt";
       hash = "sha256-2rhuopBANngq/PRCboIr+ewdawr8472cYwiLjtHCHz4=";
     })
-    # Avoid hardeningDisable = [ "format" ]; - this patch is from the project's master branch and can be removed at the next version
-    (fetchpatch {
-      url = "https://cgit.git.savannah.gnu.org/cgit/mailutils.git/patch/?id=9379ec9e25ae6bdbd3d6f5ef9930ac2176d2efe7";
-      hash = "sha256-00R1DLMDPsvz3R6UgRO1ZvgMNCiHYS3lfjqAC9VD+Y4=";
-    })
     # https://github.com/NixOS/nixpkgs/issues/223967
     # https://lists.gnu.org/archive/html/bug-mailutils/2023-04/msg00000.html
     ./don-t-use-descrypt-password-in-the-test-suite.patch
@@ -117,8 +113,21 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     dejagnu
     mkpasswd
+    nss_wrapper
   ];
 
+  preCheck = ''
+    # The nix sandbox's /etc/passwd has literal quotes around the home directory
+    # (e.g. "/build" instead of /build). imap4d's mu_homedir_assert (new in
+    # 3.21) calls stat() on this path, which fails because no directory named
+    # '"/build"' exists. Use nss_wrapper to provide a fixed passwd to the tests.
+    sed 's/"//g' /etc/passwd > "$TMPDIR/passwd"
+    sed 's/"//g' /etc/group > "$TMPDIR/group" 2>/dev/null || echo "nixbld:x:100:" > "$TMPDIR/group"
+    export LD_PRELOAD="${nss_wrapper}/lib/libnss_wrapper.so"
+    export NSS_WRAPPER_PASSWD="$TMPDIR/passwd"
+    export NSS_WRAPPER_GROUP="$TMPDIR/group"
+  '';
+
   doCheck = !stdenv.hostPlatform.isDarwin; # ERROR: All 46 tests were run, 46 failed unexpectedly.
 
   meta = {
