From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yadm: remove j2cli
Date: Sun, 24 May 2026 17:20:09 +0000
Message-ID: <523688.patch.d0607e86fb5a@nixpkgs.nixlore.dev>
In-Reply-To: <523688@nixpkgs.nixlore.dev>
References: <523688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523688/commits/d0607e86fb5a570433fdb0e12f8473659849e919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yadm/package.nix        | 7 +------
 pkgs/by-name/ya/yadmMinimal/package.nix | 1 -
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/ya/yadm/package.nix b/pkgs/by-name/ya/yadm/package.nix
index 09a35130fb86..0cd7e549a370 100644
--- a/pkgs/by-name/ya/yadm/package.nix
+++ b/pkgs/by-name/ya/yadm/package.nix
@@ -18,7 +18,6 @@
   */
   # git-crypt,
   # transcrypt,
-  j2cli,
   esh,
   gnupg,
   coreutils,
@@ -30,7 +29,6 @@
   # Templates:
   withAwk ? true,
   withEsh ? true,
-  withJ2 ? true,
 
   # Encryption:
   withGpg ? true,
@@ -86,7 +84,6 @@ resholve.mkDerivation (finalAttrs: {
       ++ lib.optional withGpg gnupg
       ++ lib.optional withOpenssl openssl
       ++ lib.optional withAwk gawk
-      ++ lib.optional withJ2 j2cli
       ++ lib.optional withEsh esh
       ++ lib.optional withTar gnutar;
       fake = {
@@ -100,7 +97,6 @@ resholve.mkDerivation (finalAttrs: {
         # see head comment
         # "$GIT_CRYPT_PROGRAM" = [ "git-crypt" ];
         # "$TRANSCRYPT_PROGRAM" = [ "transcrypt" ];
-        "$J2CLI_PROGRAM" = lib.optional withJ2 "j2";
         "$ESH_PROGRAM" = lib.optional withEsh "esh";
         # not in nixpkgs (yet)
         # "$ENVTPL_PROGRAM" = [ "envtpl" ];
@@ -117,7 +113,7 @@ resholve.mkDerivation (finalAttrs: {
         "$GPG_PROGRAM" = !withGpg;
         "$OPENSSL_PROGRAM" = !withOpenssl;
         "$AWK_PROGRAM" = !withAwk;
-        "$J2CLI_PROGRAM" = !withJ2;
+        "$J2CLI_PROGRAM" = true;
         "$ESH_PROGRAM" = !withEsh;
 
         # not in nixpkgs
@@ -129,7 +125,6 @@ resholve.mkDerivation (finalAttrs: {
               with properly in binlore and/or resholve.
       */
       execer = [
-        "cannot:${j2cli}/bin/j2"
         "cannot:${esh}/bin/esh"
         "cannot:${git}/bin/git"
         "cannot:${gnupg}/bin/gpg"
diff --git a/pkgs/by-name/ya/yadmMinimal/package.nix b/pkgs/by-name/ya/yadmMinimal/package.nix
index 7554c12469d1..8e212ac9722d 100644
--- a/pkgs/by-name/ya/yadmMinimal/package.nix
+++ b/pkgs/by-name/ya/yadmMinimal/package.nix
@@ -4,7 +4,6 @@
 yadm.override {
   withAwk = false;
   withEsh = false;
-  withJ2 = false;
   withGpg = false;
   withOpenssl = false;
 }
