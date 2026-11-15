From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/35] lxqt.lxqt-config: 2.4.0 -> 2.5.1
Date: Sun, 15 Nov 2026 19:55:53 +0000
Message-ID: <588718.patch.df8daf7c397a@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/df8daf7c397a030a8ef9ea9a3332e6f220a62a92
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/lxqt-config/compare/2.4.0...2.5.1
---
 pkgs/desktops/lxqt/lxqt-config/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
index ab6f93945ea9..12ea20df8a87 100644
--- a/pkgs/desktops/lxqt/lxqt-config/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-config/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   glib,
   kwindowsystem,
@@ -29,24 +28,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lxqt-config";
-  version = "2.4.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "lxqt-config";
     tag = finalAttrs.version;
-    hash = "sha256-BG3+/QZkqCZp7kdaHgiruOMq506l8+9KKNq+IUgoTPw=";
+    hash = "sha256-z2MgCOJeJbzFpxQ1WHDhnBIj413G6bna4wovglZvBVo=";
   };
 
-  # Remove when updating to a release containing upstream commit 8efdae2.
-  patches = [
-    (fetchpatch2 {
-      name = "fix-kscreen-build.patch";
-      url = "https://github.com/lxqt/lxqt-config/commit/8efdae223bbea13a653d66a1bca6004df77d7033.patch?full_index=1";
-      hash = "sha256-VJ4uZme4j49VKIyr87NX9z0enJwVdoK1dpXsuIFQ5jo=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
