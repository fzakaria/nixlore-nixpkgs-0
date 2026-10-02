From: "David Mkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git: properly skip gettext on musl
Date: Fri, 02 Oct 2026 15:02:41 +0000
Message-ID: <569476.patch.f1eb37157ea2@nixpkgs.nixlore.dev>
In-Reply-To: <569476@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476/commits/f1eb37157ea2d62e0b2e812575213e6697d60196
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite existing checks made to ensure gettext is not present under musl,
it ended up being unconditionally added to the closure by the patching steps.
Gettext is less appealing in musl due to lack of i18n feature parity with glibc.
Thus, we make related patches be fully skipped in musl instead.
---
 pkgs/by-name/gi/git/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 380e45075e2c..b7eee6cd8d82 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -125,9 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     # and (2) make sure `gitman.info' isn't produced since it's broken
     # (duplicate node names).
     ./docbook2texi.patch
-    # Fix references to gettext.sh at runtime: hard-code it to
-    # ${pkgs.gettext}/bin/gettext.sh instead of assuming gettext.sh is in $PATH
-    ./git-sh-i18n.patch
     # Do not search for sendmail in /usr, only in $PATH
     ./git-send-email-honor-PATH.patch
     # The 'total N' header from ls -l is unstable on ZFS and similar
@@ -149,14 +146,18 @@ stdenv.mkDerivation (finalAttrs: {
     # Hard-code the ssh executable to ${pkgs.openssh}/bin/ssh instead of
     # searching in $PATH
     ./ssh-path.patch
-  ];
+  ]
+  # Fix references to gettext.sh at runtime: hard-code it to
+  # ${pkgs.gettext}/bin/gettext.sh instead of assuming gettext.sh is in $PATH
+  ++ lib.optional (!stdenv.hostPlatform.isMusl) ./git-sh-i18n.patch;
 
   postPatch = ''
-    # Fix references to gettext introduced by ./git-sh-i18n.patch
-    substituteInPlace git-sh-i18n.sh \
-        --subst-var-by gettext ${gettext}
     substituteInPlace contrib/credential/libsecret/Makefile \
-        --replace-fail 'pkg-config' "$PKG_CONFIG"
+      --replace-fail 'pkg-config' "$PKG_CONFIG"
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isMusl) ''
+    substituteInPlace git-sh-i18n.sh \
+      --subst-var-by gettext ${gettext}
   ''
   + lib.optionalString finalAttrs.doInstallCheck ''
     # ensure we are using the correct shell when executing the test scripts
