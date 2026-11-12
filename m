From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] trayscale: add macOS application bundle
Date: Thu, 12 Nov 2026 02:13:37 +0000
Message-ID: <586993.patch.916a74c96338@nixpkgs.nixlore.dev>
In-Reply-To: <586993@nixpkgs.nixlore.dev>
References: <586993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586993/commits/916a74c96338abb6bdb24bead38bb4d286dd6864
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4f64d8fb514678c59ebb7eeae47a79e06e9cdda)
---
 pkgs/by-name/tr/trayscale/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/trayscale/package.nix b/pkgs/by-name/tr/trayscale/package.nix
index 150d4564fc54..f02a2fa0621a 100644
--- a/pkgs/by-name/tr/trayscale/package.nix
+++ b/pkgs/by-name/tr/trayscale/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   pkg-config,
@@ -8,6 +9,7 @@
   gtk4,
   gobject-introspection,
   libadwaita,
+  desktopToDarwinBundle,
 }:
 
 buildGoModule (finalAttrs: {
@@ -35,6 +37,9 @@ buildGoModule (finalAttrs: {
     pkg-config
     gobject-introspection
     wrapGAppsHook4
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
   ];
   buildInputs = [
     gtk4
