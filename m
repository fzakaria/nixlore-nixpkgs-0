From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trayscale: add macOS application bundle
Date: Mon, 29 Jun 2026 09:47:47 +0000
Message-ID: <536595.patch.e4f64d8fb514@nixpkgs.nixlore.dev>
In-Reply-To: <536595@nixpkgs.nixlore.dev>
References: <536595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536595/commits/e4f64d8fb514678c59ebb7eeae47a79e06e9cdda
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
