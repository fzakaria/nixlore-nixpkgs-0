From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numberstation: 1.4.0 -> 1.5.0
Date: Wed, 17 Jun 2026 14:46:51 +0000
Message-ID: <532694.patch.e9b7aabc5493@nixpkgs.nixlore.dev>
In-Reply-To: <532694@nixpkgs.nixlore.dev>
References: <532694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532694/commits/e9b7aabc5493c768e5323ba2679572225c31d252
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.sr.ht/~martijnbraam/numberstation/refs/1.5.0
---
 pkgs/by-name/nu/numberstation/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/numberstation/package.nix b/pkgs/by-name/nu/numberstation/package.nix
index 0915783e742a..3756c27fb3d6 100644
--- a/pkgs/by-name/nu/numberstation/package.nix
+++ b/pkgs/by-name/nu/numberstation/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromSourcehut,
+  fetchurl,
   desktop-file-utils,
   glib,
   gobject-introspection,
@@ -16,17 +17,24 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "numberstation";
-  version = "1.4.0";
+  version = "1.5.0";
 
   pyproject = false;
 
   src = fetchFromSourcehut {
     owner = "~martijnbraam";
     repo = "numberstation";
-    rev = finalAttrs.version;
-    hash = "sha256-0T/Dc2i6auuZiWjcPR72JT8yOrzmdEmbW2PS5YhmEwI=";
+    tag = finalAttrs.version;
+    hash = "sha256-N8hTXlJcekg/+dCK/tp2EhbNBtj8n9K3LHURRI5ruQQ=";
   };
 
+  patches = [
+    (fetchurl {
+      url = "https://src.fedoraproject.org/rpms/numberstation/raw/05cb9e58d879cd9d224862bb72c373374de63943/f/0001-Fix-if-statement-after-b32decode-removal.patch";
+      hash = "sha256-grTSKdXl1WIK+n4rOe/g4lczc8eIuCU1ZqHI1VNkJ8w=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs build-aux/meson
   '';
