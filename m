From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.pyxdg: fix for python 3.15
Date: Tue, 09 Jun 2026 11:58:44 +0000
Message-ID: <529901.patch.6e4274b2d5a8@nixpkgs.nixlore.dev>
In-Reply-To: <529901@nixpkgs.nixlore.dev>
References: <529901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529901/commits/6e4274b2d5a837b2bd2a53f5bad84222629318be
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyxdg/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
index 6710dd4f2dbe..a82da84f850b 100644
--- a/pkgs/development/python-modules/pyxdg/default.nix
+++ b/pkgs/development/python-modules/pyxdg/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage (finalAttrs: {
       url = "https://gitlab.freedesktop.org/xdg/pyxdg/-/commit/9291d419017263c922869d79ac1fe8d423e5f929.diff";
       sha256 = "sha256-sFChDLwBvJWkZES7mZszVChmwCuc9+oAi9fMUcwF298=";
     })
+    (fetchpatch2 {
+      name = "python315-ast.diff";
+      url = "https://gitlab.freedesktop.org/xdg/pyxdg/-/commit/63033ac306aa26d32e1439417e59ae8f8a4c9820.diff";
+      sha256 = "sha256-dK+d8DSCM9N9wzJHJssVkFElqutLkmBQvT1dg3v17MY=";
+    })
   ];
 
   postPatch = ''
