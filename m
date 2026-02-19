From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alliance: add update script
Date: Thu, 19 Feb 2026 10:52:18 +0000
Message-ID: <492053.patch.41074fc83459@nixpkgs.nixlore.dev>
In-Reply-To: <492053@nixpkgs.nixlore.dev>
References: <492053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492053/commits/41074fc834596f4ef008b7e3815bd15507458374
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alliance/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alliance/package.nix b/pkgs/by-name/al/alliance/package.nix
index 4fc3b1deb7d0..02a0552ba0de 100644
--- a/pkgs/by-name/al/alliance/package.nix
+++ b/pkgs/by-name/al/alliance/package.nix
@@ -12,11 +12,12 @@
   automake,
   autoconf,
   libtool,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "alliance";
-  version = "unstable-2025-02-24";
+  version = "5.1.1-unstable-2025-02-24";
 
   src = fetchFromGitHub {
     owner = "lip6";
@@ -68,6 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp -p distrib/*.png $out/icons/hicolor/48x48/apps/
   '';
 
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+
   meta = {
     description = "(deprecated) Complete set of free CAD tools and portable libraries for VLSI design";
     homepage = "http://coriolis.lip6.fr/";
