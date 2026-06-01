From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collabora-desktop: fix spreadsheet crash
Date: Mon, 01 Jun 2026 14:40:47 +0000
Message-ID: <526736.patch.b2b6cea4667a@nixpkgs.nixlore.dev>
In-Reply-To: <526736@nixpkgs.nixlore.dev>
References: <526736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526736/commits/b2b6cea4667a58468a0e78dedf8583e058874a4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 7d0e30aebf674e4ef32925640245b519dd8d565e)
---
 pkgs/by-name/co/collabora-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/collabora-desktop/package.nix b/pkgs/by-name/co/collabora-desktop/package.nix
index 86fc4de7f3cb..89ba894a44aa 100644
--- a/pkgs/by-name/co/collabora-desktop/package.nix
+++ b/pkgs/by-name/co/collabora-desktop/package.nix
@@ -13,7 +13,6 @@
   pam,
   pango,
   pixman,
-  pkgs,
   pkg-config,
   poco,
   python3,
@@ -47,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     patchShebangs browser/util/*.py coolwsd-systemplate-setup scripts/*
     substituteInPlace configure.ac --replace-fail '/usr/bin/env python3' python3
+
+    # workaround for QtWebEngine crash when loading 'cell' cursor
+    substituteInPlace browser/css/spreadsheet.css \
+      --replace-warn "cursor: cell" "cursor: crosshair"
   '';
 
   nativeBuildInputs = [
