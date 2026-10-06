From: "Kyle Huang" <kyle@thekylehuang.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: fix darwin resource paths and disable qt wrapping
Date: Tue, 06 Oct 2026 23:09:38 +0000
Message-ID: <571097.patch.c882b8d8ce94@nixpkgs.nixlore.dev>
In-Reply-To: <571097@nixpkgs.nixlore.dev>
References: <571097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571097/commits/c882b8d8ce941198d9e40fe75438f87a5d53d9af
X-GitHub-Login: thekylehuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index e9fe92f68808..80aea41ea9d4 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -44,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ];
 
+  # Wrapping breaks accessibility API permissions on Darwin
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
   qmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "CONFIG+=non_portable" ];
 
   postPatch = ''
@@ -64,6 +67,12 @@ stdenv.mkDerivation (finalAttrs: {
         mkdir -p $out/Applications $out/bin
         cp -r sioyek.app $out/Applications
         ln -s $out/Applications/sioyek.app/Contents/MacOS/sioyek $out/bin/sioyek
+
+        mkdir -p $out/Applications/sioyek.app/Contents/Resources
+        ln -sfn ../MacOS/shaders $out/Applications/sioyek.app/Contents/Resources/shaders
+        ln -sfn ../MacOS/prefs.config $out/Applications/sioyek.app/Contents/Resources/prefs.config
+        ln -sfn ../MacOS/keys.config $out/Applications/sioyek.app/Contents/Resources/keys.config
+        ln -sfn ../MacOS/tutorial.pdf $out/Applications/sioyek.app/Contents/Resources/tutorial.pdf
       ''
     else
       ''
