From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] openssh: fix cygwin build
Date: Tue, 30 Sep 2025 16:23:46 +0000
Message-ID: <447520.patch.40c03b5cf172@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/40c03b5cf172729eb23337c4288d6cbff3466270
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 34 +++++++++++++++++++-----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index bafb82fa5090..e145b41730cf 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -36,6 +36,7 @@
   libfido2,
   libxcrypt,
   hostname,
+  cygwin,
   nixosTests,
   withSecurityKey ? !stdenv.hostPlatform.isStatic,
   withFIDO ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isMusl && withSecurityKey,
@@ -109,6 +110,11 @@ stdenv.mkDerivation (finalAttrs: {
     # and nix store doesn't allow such fancy permission bits anyway.
     ''
       substituteInPlace Makefile.in --replace-fail '$(INSTALL) -m 4711' '$(INSTALL) -m 0711'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isCygwin ''
+      substituteInPlace configure.ac --replace-fail \
+        '/usr/lib/textreadmode.o' \
+        '${lib.getLib cygwin.newlib-cygwin}/lib/textreadmode.o'
     '';
 
   strictDeps = true;
@@ -194,8 +200,11 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) hostname
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) softhsm;
+  ++ lib.optional (
+    !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl && !stdenv.hostPlatform.isCygwin
+  ) softhsm;
 
+  # TODO: remove this when doCheck = false?
   preCheck = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
     ''
       # construct a dummy HOME
@@ -213,7 +222,9 @@ stdenv.mkDerivation (finalAttrs: {
       # invoked directly and those invoked by the "remote" session
       cat > ~/.ssh/environment.base <<EOF
       NIX_REDIRECTS=/etc/passwd=$DUMMY_PASSWD
-      ${lib.optionalString (!stdenv.hostPlatform.isStatic) "LD_PRELOAD=${libredirect}/lib/libredirect.so"}
+      ${lib.optionalString (
+        !stdenv.hostPlatform.isStatic && !stdenv.buildPlatform.isCygwin
+      ) "LD_PRELOAD=${libredirect}/lib/libredirect.so"}
       EOF
 
       # use an ssh environment file to ensure environment is set
@@ -241,11 +252,20 @@ stdenv.mkDerivation (finalAttrs: {
       # set up NIX_REDIRECTS for direct invocations
       set -a; source ~/.ssh/environment.base; set +a
     ''
-    + lib.optionalString (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) ''
-      # The extra tests check PKCS#11 interactions, which softhsm emulates with software only
-      substituteInPlace regress/test-exec.sh \
-        --replace-fail /usr/local/lib/softhsm/libsofthsm2.so ${lib.getLib softhsm}/lib/softhsm/libsofthsm2.so
-    ''
+    # See softhsm in nativeCheckInputs above.
+    +
+      lib.optionalString
+        (
+          !finalAttrs.doCheck
+          && !stdenv.hostPlatform.isDarwin
+          && !stdenv.hostPlatform.isMusl
+          && !stdenv.hostPlatform.isCygwin
+        )
+        ''
+          # The extra tests check PKCS#11 interactions, which softhsm emulates with software only
+          substituteInPlace regress/test-exec.sh \
+            --replace-fail /usr/local/lib/softhsm/libsofthsm2.so ${lib.getLib softhsm}/lib/softhsm/libsofthsm2.so
+        ''
   );
   # integration tests hard to get working on darwin with its shaky
   # sandbox
