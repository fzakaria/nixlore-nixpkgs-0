From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freefilesync: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:36:49 +0000
Message-ID: <577801.patch.c8d455187839@nixpkgs.nixlore.dev>
In-Reply-To: <577801@nixpkgs.nixlore.dev>
References: <577801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577801/commits/c8d455187839b733e2dd38fdc70a4619be687d6f
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fr/freefilesync/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fr/freefilesync/package.nix b/pkgs/by-name/fr/freefilesync/package.nix
index 7ce2f69f4381..5ef1933abcb5 100644
--- a/pkgs/by-name/fr/freefilesync/package.nix
+++ b/pkgs/by-name/fr/freefilesync/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   wrapGAppsHook3,
   unzip,
+  cacert,
   curl,
   glib,
   gtk3,
@@ -120,6 +121,9 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/icons/hicolor/128x128/apps
     unzip -j $out/Resources/Icons.zip '*Sync.png' -d $out/share/icons/hicolor/128x128/apps
 
+    rm $out/Resources/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/Resources/cacert.pem
+
     runHook postInstall
   '';
 
