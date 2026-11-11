From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowemu: fix build with system libgit2 and zstd
Date: Wed, 11 Nov 2026 18:26:58 +0000
Message-ID: <586841.patch.8d2afbaa659b@nixpkgs.nixlore.dev>
In-Reply-To: <586841@nixpkgs.nixlore.dev>
References: <586841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586841/commits/8d2afbaa659bdcdd9f13416710727484cfd461b2
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowemu/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
index 8bdb08430893..e95c7970f8bd 100644
--- a/pkgs/by-name/sn/snowemu/package.nix
+++ b/pkgs/by-name/sn/snowemu/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  libgit2,
   rustPlatform,
   fetchFromGitHub,
   makeWrapper,
@@ -15,6 +16,7 @@
   libxkbcommon,
   libGL,
   nix-update-script,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -38,7 +40,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     copyDesktopItems
   ];
 
-  buildInputs = [ alsa-lib ];
+  buildInputs = [
+    alsa-lib
+    libgit2
+    zstd
+  ];
 
   postInstall = ''
     install -Dm644 assets/snow_icon.png $out/share/icons/snowemu.png
