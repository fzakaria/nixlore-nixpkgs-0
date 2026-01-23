From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] zotero: Fix file chooser
Date: Fri, 23 Jan 2026 15:16:57 +0000
Message-ID: <483099.patch.545d8bcede9d@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/545d8bcede9dca295b0ea23e3e96ba3aee3f0116
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like org.gtk.Settings.FileChooser.gschema.xml is provided by `gtk3` but not `gtk4`.

Co-authored-by: locnide <49921473+locnide@users.noreply.github.com>
---
 pkgs/by-name/zo/zotero/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 42e373fb84b6..c267d7150e65 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -16,7 +16,7 @@
   copyDesktopItems,
   libGL,
   pciutils,
-  wrapGAppsHook4,
+  wrapGAppsHook3,
   nix-update-script,
   xvfb-run,
   doCheck ? false,
@@ -174,7 +174,7 @@ buildNpmPackage (finalAttrs: {
     gawk
     rsync
     copyDesktopItems
-    wrapGAppsHook4
+    wrapGAppsHook3
   ];
 
   patches = [
