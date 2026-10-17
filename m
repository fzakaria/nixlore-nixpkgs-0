From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-health-check: 4.8.0 -> 4.10.0
Date: Sat, 17 Oct 2026 01:28:48 +0000
Message-ID: <575070.patch.9c57018a9202@nixpkgs.nixlore.dev>
In-Reply-To: <575070@nixpkgs.nixlore.dev>
References: <575070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575070/commits/9c57018a9202f2a84cb8995400fbcad1133a9cff
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable package based on python version as
django-health-check 4.9.0 dropped support for Python < 3.14.
---
 .../python-modules/django-health-check/default.nix         | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
index 921c5ba00c37..d273822e6351 100644
--- a/pkgs/development/python-modules/django-health-check/default.nix
+++ b/pkgs/development/python-modules/django-health-check/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  pythonOlder,
   celery,
   fetchFromGitHub,
   flit-core,
@@ -24,14 +25,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-health-check";
-  version = "4.8.0";
+  version = "4.10.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.14";
+
   src = fetchFromGitHub {
     owner = "codingjoe";
     repo = "django-health-check";
     tag = finalAttrs.version;
-    hash = "sha256-nz6ymaUz9FsNexFfMebVZ7+a1zExXCaDRC52Ly/OgP4=";
+    hash = "sha256-l4/C6Z6SbNP4AZXDTl8WE45MXO6CN+RBwAOqsBhhZFQ=";
   };
 
   build-system = [
