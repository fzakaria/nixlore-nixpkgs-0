From: "David Mkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git: streamline gettext usage via withGettext
Date: Fri, 02 Oct 2026 15:02:43 +0000
Message-ID: <569476.patch.3c6687c88905@nixpkgs.nixlore.dev>
In-Reply-To: <569476@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476/commits/3c6687c889054e0ba47f9e70318e292dd940f800
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index c36ae49d4e76..7d0ef636b9ed 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -32,7 +32,7 @@
   svnSupport ? false,
   subversionClient,
   perlSupport ? stdenv.buildPlatform == stdenv.hostPlatform,
-  nlsSupport ? true,
+  withGettext ? !stdenv.hostPlatform.isMusl,
   osxkeychainSupport ? stdenv.hostPlatform.isDarwin,
   guiSupport ? false,
   # Disable the manual since libxslt doesn't seem to parse the files correctly.
@@ -149,13 +149,13 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   # Fix references to gettext.sh at runtime: hard-code it to
   # ${pkgs.gettext}/bin/gettext.sh instead of assuming gettext.sh is in $PATH
-  ++ lib.optional (!stdenv.hostPlatform.isMusl) ./git-sh-i18n.patch;
+  ++ lib.optional withGettext ./git-sh-i18n.patch;
 
   postPatch = ''
     substituteInPlace contrib/credential/libsecret/Makefile \
       --replace-fail 'pkg-config' "$PKG_CONFIG"
   ''
-  + lib.optionalString (!stdenv.hostPlatform.isMusl) ''
+  + lib.optionalString withGettext ''
     substituteInPlace git-sh-i18n.sh \
       --subst-var-by gettext ${gettext}
   ''
@@ -261,9 +261,8 @@ stdenv.mkDerivation (finalAttrs: {
     "NO_INET_PTON="
   ]
   ++ (if stdenv.hostPlatform.isDarwin then [ "NO_APPLE_COMMON_CRYPTO=1" ] else [ "sysconfdir=/etc" ])
-  ++ lib.optional stdenv.hostPlatform.isMusl "NO_GETTEXT=YesPlease"
+  ++ lib.optional (!withGettext) "NO_GETTEXT=YesPlease"
   ++ lib.optional withpcre2 "USE_LIBPCRE2=1"
-  ++ lib.optional (!nlsSupport) "NO_GETTEXT=1"
   # git-gui refuses to start with the version of tk distributed with
   # macOS Catalina. We can prevent git from building the .app bundle
   # by specifying an invalid tk framework. The postInstall step will
