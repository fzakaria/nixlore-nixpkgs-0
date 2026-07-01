From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-health-check: migrate to finalAttrs
Date: Wed, 01 Jul 2026 19:30:40 +0000
Message-ID: <537546.patch.b289668d6fb1@nixpkgs.nixlore.dev>
In-Reply-To: <537546@nixpkgs.nixlore.dev>
References: <537546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537546/commits/b289668d6fb1af9c9015a6bbdcfaa140c24d145a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-health-check/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
index 0b39dfe53897..bd55993ab048 100644
--- a/pkgs/development/python-modules/django-health-check/default.nix
+++ b/pkgs/development/python-modules/django-health-check/default.nix
@@ -20,7 +20,7 @@
   feedparser,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-health-check";
   version = "4.4.3";
   pyproject = true;
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "codingjoe";
     repo = "django-health-check";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-brC/gMqxo6BsfMA+4u9alOtIH4js4EgdExT1LL0QXxU=";
   };
 
@@ -93,11 +93,11 @@ buildPythonPackage rec {
   meta = {
     description = "Pluggable app that runs a full check on the deployment";
     homepage = "https://github.com/codingjoe/django-health-check";
-    changelog = "https://github.com/codingjoe/django-health-check/releases/tag/${src.tag}";
+    changelog = "https://github.com/codingjoe/django-health-check/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       onny
       dav-wolff
     ];
   };
-}
+})
