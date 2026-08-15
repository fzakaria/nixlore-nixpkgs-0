From: =?utf-8?q?Barnab=C3=A9_BALP?= <contact@barnabebalp.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update flatpak version to 1.16.7
Date: Sat, 15 Aug 2026 14:12:33 +0000
Message-ID: <552986.patch.68bf6b4f1e3e@nixpkgs.nixlore.dev>
In-Reply-To: <552986@nixpkgs.nixlore.dev>
References: <552986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552986/commits/68bf6b4f1e3e7d77de0f027136cf3e359486571a
X-GitHub-Login: bbalp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 5e9a0b3b2cff..730f0fabd33e 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchFromGitHub,
   pkgsCross,
   appstream,
   bison,
@@ -80,7 +81,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatpak";
-  version = "1.16.6";
+  version = "1.16.7";
 
   # TODO: split out lib once we figure out what to do with triggerdir
   outputs = [
@@ -96,9 +97,11 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional finalAttrs.doCheck "installedTests"
   ++ lib.optional withMan "man";
 
-  src = fetchurl {
-    url = "https://github.com/flatpak/flatpak/releases/download/${finalAttrs.version}/flatpak-${finalAttrs.version}.tar.xz";
-    hash = "sha256-HmPn8/5EtgLzTZKm/kb9ijvGvpRgwDwmgeV5dsZY7sM=";
+  src = fetchFromGitHub {
+    owner = "flatpak";
+    repo = "flatpak";
+    rev = "187a5439b5712c5806b46988f0c2e35bccbaa1f8"; # flatpak-1.16.x
+    sha256 = "sha256-2eARgsiC/lDbV7LaQ9CaNTeuBbzbRav8dVsl+xrJG2g=";
   };
 
   patches = [
