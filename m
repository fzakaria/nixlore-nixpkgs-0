From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] junction: 1.12 -> 1.13
Date: Thu, 01 Oct 2026 19:46:45 +0000
Message-ID: <569148.patch.f52311dc52ca@nixpkgs.nixlore.dev>
In-Reply-To: <569148@nixpkgs.nixlore.dev>
References: <569148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569148/commits/f52311dc52ca94507d893709f665f10fde855fde
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/sonnyp/Junction/compare/v1.12...v1.13
---
 pkgs/by-name/ju/junction/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/junction/package.nix b/pkgs/by-name/ju/junction/package.nix
index 531b7a91d4b5..5eac562540d2 100644
--- a/pkgs/by-name/ju/junction/package.nix
+++ b/pkgs/by-name/ju/junction/package.nix
@@ -11,6 +11,7 @@
   pkg-config,
   wrapGAppsHook4,
   gjs,
+  glib,
   gtk4,
   libadwaita,
   libportal-gtk4,
@@ -19,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "junction";
-  version = "1.12";
+  version = "1.13";
 
   src = fetchFromGitHub {
     owner = "sonnyp";
     repo = "junction";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sl/NeElAp/SWHp0BdXycrZYCgm4I4MFx/uHnQf78H8g=";
+    hash = "sha256-eAcf7iIYOZeQcUt8F06gCY6jGAtGHuLIAzoShOF0MRo=";
     fetchSubmodules = true;
   };
 
@@ -64,6 +65,13 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "1s|.*|#!/usr/bin/gjs -m|" $out/bin/re.sonny.Junction
   '';
 
+  # Needs `gio` to modify mime defaults at runtime.
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix "PATH" : "${lib.makeBinPath [ glib ]}"
+    )
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
