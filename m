From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] gnome-keysign: Fix eval
Date: Sat, 06 Sep 2025 17:34:25 +0000
Message-ID: <440720.patch.f26cbb942554@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/f26cbb942554f461a548e2c1a4dc18365a8dc6ee
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

future package is marked as broken so this was not evaluating.
As a result, in conjunction with https://github.com/python/cpython/issues/103847,
update.nix froze when trying to bump GNOME package set.
---
 pkgs/by-name/gn/gnome-keysign/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-keysign/package.nix b/pkgs/by-name/gn/gnome-keysign/package.nix
index 0e17038371b9..871de9db73c0 100644
--- a/pkgs/by-name/gn/gnome-keysign/package.nix
+++ b/pkgs/by-name/gn/gnome-keysign/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitLab,
+  fetchpatch,
   python3,
   wrapGAppsHook3,
   gobject-introspection,
@@ -22,6 +23,14 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-k77z8Yligzs4rHpPckRGcC5qnCHynHQRjdDkzxwt1Ss=";
   };
 
+  patches = [
+    # Remove broken future dependency
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-keysign/-/commit/ea197254baf70a499a371678369eda85aff7a4c5.patch";
+      hash = "sha256-Msd0NzNAkoAAxZ/WNiM3xV382lnx+xT6gyQiNGDEMM8=";
+    })
+  ];
+
   nativeBuildInputs = [
     wrapGAppsHook3
     gobject-introspection
@@ -43,7 +52,6 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [
     dbus-python
-    future
     gpgme
     magic-wormhole
     pygobject3
