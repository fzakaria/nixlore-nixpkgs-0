From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] nxwitness-client: switch to libxml2_13 that has patches for 5 CVEs
Date: Fri, 22 Aug 2025 22:43:35 +0000
Message-ID: <436007.patch.b2c3786c5d87@nixpkgs.nixlore.dev>
In-Reply-To: <436007@nixpkgs.nixlore.dev>
References: <436007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436007/commits/b2c3786c5d8743124ec2a9304e5051aeed0a47aa
X-GitHub-Login: LegusX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nxwitness-client/package.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
index e8fbdf169cab..741eb0f8dc7b 100644
--- a/pkgs/by-name/nx/nxwitness-client/package.nix
+++ b/pkgs/by-name/nx/nxwitness-client/package.nix
@@ -12,7 +12,7 @@
   libudev-zero,
   libxcb,
   libxkbfile,
-  libxml2,
+  libxml2_13,
   libxslt,
   openal,
   qt6Packages,
@@ -26,19 +26,6 @@ let
   version = "6.0.3";
   build = "40736";
 
-  libxml2_13 = libxml2.overrideAttrs (oldAttrs: rec {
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
   buildInputs = [
     glib
     gst_all_1.gst-plugins-base
