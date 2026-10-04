From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] grsync: drop libunity dependency
Date: Sun, 04 Oct 2026 14:58:17 +0000
Message-ID: <570175.patch.ee6c1a4d790a@nixpkgs.nixlore.dev>
In-Reply-To: <570175@nixpkgs.nixlore.dev>
References: <570175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570175/commits/ee6c1a4d790a5ddb5848b970697a86cbaf26ad86
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop libunity dependency, together with some related build inputs that are
no longer required when not providing libunity.
libunity can be considered obsolete, and removing the dependency should not
negatively impact users.
---
 pkgs/by-name/gr/grsync/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/gr/grsync/package.nix b/pkgs/by-name/gr/grsync/package.nix
index 514a194af9f7..20915e37a877 100644
--- a/pkgs/by-name/gr/grsync/package.nix
+++ b/pkgs/by-name/gr/grsync/package.nix
@@ -2,11 +2,8 @@
   lib,
   stdenv,
   fetchurl,
-  dee,
   gtk3,
   intltool,
-  libdbusmenu-gtk3,
-  libunity,
   pkg-config,
   rsync,
   wrapGAppsHook3,
@@ -28,10 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    dee
     gtk3
-    libdbusmenu-gtk3
-    libunity
     rsync
   ];
 
