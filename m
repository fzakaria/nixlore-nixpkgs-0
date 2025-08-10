From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] ciscoPacketTracer7: use libxml2_13
Date: Sun, 10 Aug 2025 10:37:02 +0000
Message-ID: <432489.patch.9eaf74287700@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/9eaf74287700b0172863194d0e25e0dcd5022706
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/ciscoPacketTracer7/package.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
index bbdead8e26a8..bb86979e75e9 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
@@ -4,8 +4,7 @@
   buildFHSEnv,
   copyDesktopItems,
   dpkg,
-  fetchurl,
-  libxml2,
+  libxml2_13,
   lndir,
   makeDesktopItem,
   makeWrapper,
@@ -50,19 +49,6 @@ let
     ];
   };
 
-  libxml2' = libxml2.overrideAttrs (oldAttrs: rec {
-    version = "2.13.8";
-    src = fetchurl {
-      url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
-      hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
-    };
-    meta = oldAttrs.meta // {
-      knownVulnerabilities = oldAttrs.meta.knownVulnerabilities or [ ] ++ [
-        "CVE-2025-6021"
-      ];
-    };
-  });
-
   fhs = buildFHSEnv {
     pname = "packettracer7";
     inherit version;
@@ -79,7 +65,7 @@ let
         libpulseaudio
         libudev0-shim
         libxkbcommon
-        libxml2'
+        libxml2_13
         libxslt
         nspr
         nss
