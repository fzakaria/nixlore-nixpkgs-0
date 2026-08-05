From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.os-client-config: replace deprecated assertItemsEqual
Date: Wed, 05 Aug 2026 10:00:49 +0000
Message-ID: <549475.patch.d644eade0a7d@nixpkgs.nixlore.dev>
In-Reply-To: <549475@nixpkgs.nixlore.dev>
References: <549475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549475/commits/d644eade0a7d9f802e17ef178a1b53edee351fdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/os-client-config/default.nix          | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
index 9e64f72bd64f..21ac2f3c9fa7 100644
--- a/pkgs/development/python-modules/os-client-config/default.nix
+++ b/pkgs/development/python-modules/os-client-config/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  fetchpatch,
   fetchPypi,
   fixtures,
   jsonschema,
@@ -26,6 +27,14 @@ buildPythonPackage rec {
     hash = "sha256-4WomDy/VAK8U8Ve5t7fWkpLOg7D4pGHsaM5qikKWfL0=";
   };
 
+  patches = [
+    # Replace deprecated assertItemsEqual
+    (fetchpatch {
+      url = "https://github.com/openstack/os-client-config/commit/a72d8845545d6ac3b64b6fc48d0e2ada5750f6fe.patch";
+      hash = "sha256-i8DZCdpZ8yoN0WHseczycI4iwDP55Ibzo0KLy7Moy4M=";
+    })
+  ];
+
   build-system = [
     pbr
     setuptools
