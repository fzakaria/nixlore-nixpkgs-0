From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iio-oscilliscope: 0.17 -> 0.18
Date: Sun, 28 Jun 2026 22:40:46 +0000
Message-ID: <536472.patch.1b89d64fe653@nixpkgs.nixlore.dev>
In-Reply-To: <536472@nixpkgs.nixlore.dev>
References: <536472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536472/commits/1b89d64fe653c0921a19e3898dba4ee2ea537842
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-oscilloscope/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
index 85ffb4703a76..73ddd48ad30e 100644
--- a/pkgs/by-name/ii/iio-oscilloscope/package.nix
+++ b/pkgs/by-name/ii/iio-oscilloscope/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   wrapGAppsHook3,
@@ -23,23 +22,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iio-oscilloscope";
-  version = "0.17";
+  version = "0.18";
 
   src = fetchFromGitHub {
     owner = "analogdevicesinc";
     repo = "iio-oscilloscope";
-    rev = "v${finalAttrs.version}-master";
-    hash = "sha256-wCeOLAkrytrBaXzUbNu8z2Ayz44M+b+mbyaRoWHpZYU=";
+    rev = "v${finalAttrs.version}-main";
+    hash = "sha256-lAP8rI1YnBMmwWBDxfQOV5W8NYscQbb7lh/ZhG893p0=";
   };
 
-  patches = [
-    # make sure the sizeof argument to calloc is the second argument.
-    (fetchpatch {
-      url = "https://github.com/analogdevicesinc/iio-oscilloscope/commit/565cade20566d50adec7be191a6dd7b21217f878.patch";
-      hash = "sha256-JeRve3xtWi+EcZR+qZlek+YwAbPB56OYxkFVd8MmIb0=";
-    })
-  ];
-
   postPatch = ''
     # error: 'idx' may be used uninitialized
     substituteInPlace plugins/lidar.c --replace-fail "int i, j, idx;" "int i, j, idx = 0;"
