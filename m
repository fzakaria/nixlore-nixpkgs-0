From: "r-xyz" <100710244+r-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ideamaker: 5.2.2.8570 --> 5.5.0.8810
Date: Fri, 16 Oct 2026 16:56:25 +0000
Message-ID: <574909.patch.fad2224d46a5@nixpkgs.nixlore.dev>
In-Reply-To: <574909@nixpkgs.nixlore.dev>
References: <574909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574909/commits/fad2224d46a55153329a70502c9dde0d3da57c50
X-GitHub-Login: r-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated ideamaker to [5.5.0.8810](https://www.raise3d.com/news/ideamaker-5-5-0-release-notes/)
Added libvlc dependency

(cherry picked from commit 30a189095ae2ca453bfbbdb37a9f0c456859a3ba)
---
 pkgs/by-name/id/ideamaker/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index 3cf22b635dc9..a341ea71ad78 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -14,6 +14,7 @@
   libpsl,
   libsForQt5,
   libredirect,
+  libvlc,
   libx11,
   lz4,
   makeDesktopItem,
@@ -26,7 +27,7 @@
 }:
 let
   pname = "ideamaker";
-  version = "5.2.2.8570";
+  version = "5.5.0.8810";
   semver = lib.strings.concatStringsSep "." (lib.lists.init (builtins.splitVersion version));
   description = "Raise3D's 3D slicer software";
 in
@@ -34,7 +35,7 @@ stdenv.mkDerivation {
   inherit pname version;
   src = fetchurl {
     url = "https://downcdn.raise3d.com/ideamaker/release/${semver}/ideaMaker_${version}-ubuntu_amd64.deb";
-    hash = "sha256-kXcgVuuPTMWoOCrEztiedJrZrTbFx1xHyzzh4y2b0UA=";
+    hash = "sha256-EXvRxU5AWbFSn4acw9n9Q003r/GB9q/iL5qD0wo+LDM=";
   };
 
   nativeBuildInputs = [
@@ -57,6 +58,7 @@ stdenv.mkDerivation {
     libpsl
     libsForQt5.qtbase
     libsForQt5.qt5.qtwayland
+    libvlc
   ];
 
   installPhase = ''
