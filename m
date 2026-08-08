From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-scim2: 0.20.0 -> 0.21.0, fix build
Date: Sat, 08 Aug 2026 16:21:35 +0000
Message-ID: <550526.patch.852fe5006c30@nixpkgs.nixlore.dev>
In-Reply-To: <550526@nixpkgs.nixlore.dev>
References: <550526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550526/commits/852fe5006c30a116d0f6171171f4248fb4616756
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also applies patches for Python 3.14 compat.
---
 .../python-modules/django-scim2/default.nix   | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-scim2/default.nix b/pkgs/development/python-modules/django-scim2/default.nix
index 28a2313cf548..505c38ec6d6e 100644
--- a/pkgs/development/python-modules/django-scim2/default.nix
+++ b/pkgs/development/python-modules/django-scim2/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   poetry-core,
@@ -18,16 +19,35 @@
 
 buildPythonPackage rec {
   pname = "django-scim2";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "15five";
     repo = "django-scim2";
     tag = version;
-    hash = "sha256-OsfC6Jc/oQl6nzy3Nr3vkY+XicRxUoV62hK8MHa3LJ8=";
+    hash = "sha256-8zPUlvVHVowzPU+sfQGoOrJ+Vdm8zVKI5V+wTJnIBZ0=";
   };
 
+  patches = [
+    # These two patches update dependencies & the min. python version.
+    # They're applied such that the third can be applied trivially.
+    (fetchpatch {
+      url = "https://github.com/15five/django-scim2/commit/df3bd25d477928ceecdd02410babf9b59e67c595.patch";
+      hash = "sha256-BkBBbxImCKfSBDY7hTmKX6z/+l7H2MRmIJ4VHKxFtnM=";
+    })
+    (fetchpatch {
+      url = "https://github.com/15five/django-scim2/commit/be4e67f158b50fd216d723024d975d8b15f4031a.patch";
+      hash = "sha256-IE8yg7qdv5UWla5T1erAM3KK7TAb3qYBqjNJdV4+8C0=";
+    })
+    # Python 3.14 compat
+    # Includes support for newer Django.
+    (fetchpatch {
+      url = "https://github.com/15five/django-scim2/commit/131ec58a94c66f2f1b205a96e9405c76828de7db.patch";
+      hash = "sha256-KafF2I6CFCVz96NVHBoGmJLB6ejdLJaWBx2F0EoEwrI=";
+    })
+  ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
