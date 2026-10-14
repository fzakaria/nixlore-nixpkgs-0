From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ninja_1_11: drop
Date: Wed, 14 Oct 2026 02:47:41 +0000
Message-ID: <573853.patch.929e6dec1df3@nixpkgs.nixlore.dev>
In-Reply-To: <573853@nixpkgs.nixlore.dev>
References: <573853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573853/commits/929e6dec1df3e80f8fc41ad523c25674d8ce7813
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was added in 05ccba8ceef70e4e30c3952b69a9364f0c2c8a1b for the Swift
5.8 workaround in 8dfed1b9a444dca8e41a1d0f90436664f902634e.

The Swift 6.2.4 update (f467180b4c6ecc14284ce4539a291939b9821ce6)
removed its last user.
---
 pkgs/by-name/ni/ninja/package.nix | 25 ++-----------------------
 pkgs/top-level/all-packages.nix   |  2 --
 2 files changed, 2 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
index 39a2ada4da2a..2cac9b4374c8 100644
--- a/pkgs/by-name/ni/ninja/package.nix
+++ b/pkgs/by-name/ni/ninja/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   asciidoc,
   docbook_xml_dtd_45,
   docbook_xsl,
@@ -13,29 +12,17 @@
   buildPackages,
   buildDocs ? true,
   nix-update-script,
-  ninjaRelease ? "latest",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ninja";
-  version =
-    {
-      "1.11" = "1.11.1";
-      latest = "1.13.2";
-    }
-    .${ninjaRelease};
+  version = "1.13.2";
 
   src = fetchFromGitHub {
     owner = "ninja-build";
     repo = "ninja";
     tag = "v${finalAttrs.version}";
-    hash =
-      {
-        # TODO: Remove Ninja 1.11 as soon as possible.
-        "1.11" = "sha256-LvV/Fi2ARXBkfyA1paCRmLUwCh/rTyz+tGMg2/qEepI=";
-        latest = "sha256-D9HsIjv8EJ1qAdXFAKy260K77cCvopgQ2Fx6uXpt6VI=";
-      }
-      .${ninjaRelease} or (throw "Unsupported Ninja release: ${ninjaRelease}");
+    hash = "sha256-D9HsIjv8EJ1qAdXFAKy260K77cCvopgQ2Fx6uXpt6VI=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
@@ -56,14 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./0001-spawn-sh-instead-of-bin-sh.patch
-  ]
-  # TODO: remove together with ninja 1.11
-  ++ lib.optionals (lib.versionOlder finalAttrs.version "1.12") [
-    (fetchpatch {
-      name = "ninja1.11-python3.13-compat.patch";
-      url = "https://github.com/ninja-build/ninja/commit/9cf13cd1ecb7ae649394f4133d121a01e191560b.patch";
-      hash = "sha256-zlMs9LDJ2thtiSUjbsONyqoyYxrB/Ilt2Ljr0nCU6nQ=";
-    })
   ];
 
   postPatch = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8ee95daaf6e..79064d31a710 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8852,8 +8852,6 @@ with pkgs;
   netmaker = callPackage ../applications/networking/netmaker { subPackages = [ "." ]; };
   netmaker-full = callPackage ../applications/networking/netmaker { };
 
-  ninja_1_11 = callPackage ../by-name/ni/ninja/package.nix { ninjaRelease = "1.11"; };
-
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
   pijuice = with python3Packages; toPythonApplication pijuice;
