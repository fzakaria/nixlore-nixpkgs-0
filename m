From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-health-check: adjust build-system
Date: Tue, 02 Sep 2025 17:37:49 +0000
Message-ID: <439654.patch.2d2099d657fc@nixpkgs.nixlore.dev>
In-Reply-To: <439654@nixpkgs.nixlore.dev>
References: <439654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439654/commits/2d2099d657fc2255ed9c0868d5736320254da0f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-health-check/default.nix        | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
index 229f31e1892e..6c20c23688e4 100644
--- a/pkgs/development/python-modules/django-health-check/default.nix
+++ b/pkgs/development/python-modules/django-health-check/default.nix
@@ -6,13 +6,14 @@
   django-storages,
   django,
   fetchFromGitHub,
+  flit-core,
+  flit-scm,
   gitMinimal,
   mock,
   pytest-cov-stub,
   pytest-django,
   pytestCheckHook,
   redis,
-  setuptools-scm,
   sphinx,
 }:
 
@@ -28,7 +29,10 @@ buildPythonPackage rec {
     hash = "sha256-qgABCDWKGYZ67sKvCozUQfmYcKWMpEVNLxInTnIaojk=";
   };
 
-  build-system = [ setuptools-scm ];
+  build-system = [
+    flit-core
+    flit-scm
+  ];
 
   buildInputs = [
     sphinx
