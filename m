From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] openshadinglanguage: expose in python3Packages
Date: Sat, 08 Nov 2025 15:33:25 +0000
Message-ID: <459786.patch.e1a591b557e0@nixpkgs.nixlore.dev>
In-Reply-To: <459786@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786/commits/e1a591b557e084e338de73d0f7fe6edc06910278
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It produces a Python module, so we want it to be here.

Once-upon-a-time someone told me `python3.pkgs` doesn’t work with
splicing or cross-compilation or something, so change that.
---
 pkgs/by-name/op/openshadinglanguage/package.nix | 4 ++--
 pkgs/top-level/python-packages.nix              | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index 7f6874b3a6bb..f905ef8ccefe 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -13,7 +13,7 @@
   openimageio,
   partio,
   pugixml,
-  python3,
+  python3Packages,
   robin-map,
   stdenv,
   util-linux,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     openimageio
     partio
     pugixml
-    python3.pkgs.pybind11
+    python3Packages.pybind11
     robin-map
     util-linux # needed just for hexdump
     zlib
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 393a4395b165..bbbfb362af06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11448,6 +11448,10 @@ self: super: with self; {
 
   opensfm = callPackage ../development/python-modules/opensfm { };
 
+  openshadinglanguage = toPythonModule (
+    pkgs.openshadinglanguage.override { python3Packages = self; }
+  );
+
   openshift = callPackage ../development/python-modules/openshift { };
 
   opensimplex = callPackage ../development/python-modules/opensimplex { };
