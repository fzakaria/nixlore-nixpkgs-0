From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-colorful: fix build
Date: Fri, 30 Oct 2026 16:12:37 +0000
Message-ID: <581036.patch.63ba14844533@nixpkgs.nixlore.dev>
In-Reply-To: <581036@nixpkgs.nixlore.dev>
References: <581036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581036/commits/63ba14844533dc4a944ad0860c5e5405276236eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-colorful/default.nix     | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-colorful/default.nix b/pkgs/development/python-modules/django-colorful/default.nix
index a628f6609bc9..aea6d3426c72 100644
--- a/pkgs/development/python-modules/django-colorful/default.nix
+++ b/pkgs/development/python-modules/django-colorful/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   django,
   setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
@@ -12,11 +13,20 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "django_colorful";
+    inherit version;
     hash = "sha256-9mg3SyD22BNaLeRTTKDW2L2z1GI124ZkqNhTLlrw9m4=";
   };
 
-  build-system = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools_scm>=8" "setuptools_scm"
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   buildInputs = [ django ];
 
