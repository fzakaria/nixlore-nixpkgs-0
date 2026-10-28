From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine{,-full}: 12.9.4 -> 12.11.1
Date: Wed, 28 Oct 2026 09:09:18 +0000
Message-ID: <579977.patch.96fbfb7589d3@nixpkgs.nixlore.dev>
In-Reply-To: <579977@nixpkgs.nixlore.dev>
References: <579977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579977/commits/96fbfb7589d3ea2e3d8464cc1b7ea43b48bfce01
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Limine-Bootloader/Limine/blob/v12.11.1/ChangeLog
Diff: https://github.com/Limine-Bootloader/Limine/compare/v12.9.4...v12.11.1

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/li/limine/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index db48364b11f2..4741944453b2 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -47,14 +47,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.9.4";
+  version = "12.11.1";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-T3X/yo4RoQMOQ+K5q4L6waD4mF4cQNQp/qn9KXJpNEc=";
+    hash = "sha256-lbS1L7r+660U1fr55zv5dNpY9o1B0XE7zEUnErrd670=";
   };
 
   enableParallelBuilding = true;
@@ -102,8 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     badPlatforms = lib.platforms.darwin;
     # Caution. Some submodules have different licenses.
     license = with lib.licenses; [
-      asl20 # cc-runtime
-      bsd0 # freestanding-headers, freestanding-toolchain, limine-protocol, pdgzip
+      bsd0 # freestanding-lgrt, freestanding-headers, freestanding-toolchain, limine-protocol, pdgzip
       bsd2 # limine, flanterm, libfdt, PicoEFI
       bsd2Patent # PicoEFI
       bsd3 # PicoEFI
