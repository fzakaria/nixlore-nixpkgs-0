From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-colorful: migrate to finalAttrs
Date: Fri, 30 Oct 2026 16:12:38 +0000
Message-ID: <581036.patch.84e972944d1e@nixpkgs.nixlore.dev>
In-Reply-To: <581036@nixpkgs.nixlore.dev>
References: <581036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581036/commits/84e972944d1e081206103a0f7d90a4aece253d27
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-colorful/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-colorful/default.nix b/pkgs/development/python-modules/django-colorful/default.nix
index aea6d3426c72..ea5109e7fca8 100644
--- a/pkgs/development/python-modules/django-colorful/default.nix
+++ b/pkgs/development/python-modules/django-colorful/default.nix
@@ -7,14 +7,14 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-colorful";
   version = "1.4.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "django_colorful";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-9mg3SyD22BNaLeRTTKDW2L2z1GI124ZkqNhTLlrw9m4=";
   };
 
@@ -41,4 +41,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
