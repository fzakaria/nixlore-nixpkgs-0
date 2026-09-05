From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libsigcxx_2_0: modernize
Date: Sat, 05 Sep 2026 06:20:50 +0000
Message-ID: <560126.patch.562727f5bf95@nixpkgs.nixlore.dev>
In-Reply-To: <560126@nixpkgs.nixlore.dev>
References: <560126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560126/commits/562727f5bf955de11c65f95feff703d2f2aa378a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsigcxx_3_0/2.0.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libsigcxx_3_0/2.0.nix b/pkgs/by-name/li/libsigcxx_3_0/2.0.nix
index 260e21855ee3..dbd05819626c 100644
--- a/pkgs/by-name/li/libsigcxx_3_0/2.0.nix
+++ b/pkgs/by-name/li/libsigcxx_3_0/2.0.nix
@@ -8,7 +8,7 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libsigc++";
   version = "2.12.1";
 
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   src = fetchurl {
-    url = "mirror://gnome/sources/libsigc++/${lib.versions.majorMinor version}/libsigc++-${version}.tar.xz";
-    sha256 = "sha256-qdvuMjNR0Qm3ruB0qcuJyj57z4rY7e8YUfTPNZvVCEM=";
+    url = "mirror://gnome/sources/libsigc++/${lib.versions.majorMinor finalAttrs.version}/libsigc++-${finalAttrs.version}.tar.xz";
+    hash = "sha256-qdvuMjNR0Qm3ruB0qcuJyj57z4rY7e8YUfTPNZvVCEM=";
   };
 
   outputs = [
@@ -48,4 +48,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.all;
   };
-}
+})
