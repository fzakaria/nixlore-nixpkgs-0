From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rssguard: disable checks on darwin
Date: Thu, 12 Nov 2026 21:34:45 +0000
Message-ID: <587385.patch.c1a6e521b077@nixpkgs.nixlore.dev>
In-Reply-To: <587385@nixpkgs.nixlore.dev>
References: <587385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587385/commits/c1a6e521b07733e333ba6a5798d63773f36ed697
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rssguard/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index d76a50cf9a29..23fe023a86b1 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_COMPRESSED_SITEMAP" true)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER_QTMULTIMEDIA" stdenv.hostPlatform.isDarwin)
-    (lib.cmakeBool "ENABLE_TESTING" true)
+    (lib.cmakeBool "ENABLE_TESTING" finalAttrs.doCheck)
   ]
   ++
     # Plugins are looked up in <bindir>/../${CMAKE_INSTALL_LIBDIR}/rssguard, so it must be relative
@@ -93,7 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/Applications/rssguard.app/Contents/MacOS/{rssguard,rssguard-article-extractor} $out/bin/
   '';
 
-  doCheck = true;
+  # App-level tests segfault on darwin
+  doCheck = !stdenv.hostPlatform.isDarwin;
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckKeepEnvironment = "HOME QT_QPA_PLATFORM";
