From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remind: Replace gitUpdate with custom update script
Date: Tue, 22 Sep 2026 12:06:48 +0000
Message-ID: <565824.patch.1b4622190777@nixpkgs.nixlore.dev>
In-Reply-To: <565824@nixpkgs.nixlore.dev>
References: <565824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565824/commits/1b46221907777e6023c03bc56589a89b8f5430e6
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remind/package.nix | 5 +----
 pkgs/by-name/re/remind/update.sh   | 7 +++++++
 2 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100755 pkgs/by-name/re/remind/update.sh

diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index 567713b94e5b..58acae52a5a6 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchzip,
-  gitUpdater,
   bashNonInteractive,
   tk,
   tclPackages,
@@ -51,9 +50,7 @@ tcl.mkTclDerivation (finalAttrs: {
     ];
   };
 
-  passthru.updateScript = gitUpdater {
-    ignoredVersions = "-BETA";
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     homepage = "https://dianne.skoll.ca/projects/remind/";
diff --git a/pkgs/by-name/re/remind/update.sh b/pkgs/by-name/re/remind/update.sh
new file mode 100755
index 000000000000..bee41e15f04c
--- /dev/null
+++ b/pkgs/by-name/re/remind/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gnused nix-update
+
+updateUrl="https://dianne.skoll.ca/projects/remind/"
+version=$(curl -sL "${updateUrl}" \
+  | sed -nEe '/(BETA|\.sig)/q;/>remind/s/.*>remind-([^<]*).tar.gz<.*/\1/p')
+nix-update --version="$version" remind
