From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-paintstore: modernize
Date: Mon, 07 Sep 2026 11:46:42 +0000
Message-ID: <560854.patch.2b00d7f8b0a7@nixpkgs.nixlore.dev>
In-Reply-To: <560854@nixpkgs.nixlore.dev>
References: <560854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560854/commits/2b00d7f8b0a71a550895cde9106143fab5273bd8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-paintstore/default.nix     | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-paintstore/default.nix b/pkgs/development/python-modules/django-paintstore/default.nix
index c524049c237a..e0bcbd7dcacd 100644
--- a/pkgs/development/python-modules/django-paintstore/default.nix
+++ b/pkgs/development/python-modules/django-paintstore/default.nix
@@ -5,23 +5,27 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-paintstore";
   version = "0.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "12wxgwv1qbkfq7w5i7bm7aidv655c2sxp0ym73qf8606dxbjcwwg";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-j3MmV28GGOTwONWD27VgpZjdojp1nVj4wW4uHDZ/nYs=";
   };
 
   build-system = [ setuptools ];
 
   doCheck = false;
 
+  pythonImportsCheck = [ "paintstore" ];
+
   meta = {
     description = "Django app that integrates jQuery ColorPicker with the Django admin";
     homepage = "https://github.com/gsiegman/django-paintstore";
     license = lib.licenses.mit;
   };
-}
+})
