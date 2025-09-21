From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-bootstrap5: 25.1 -> 25.2
Date: Sun, 21 Sep 2025 07:30:11 +0000
Message-ID: <444886.patch.de1e5f1eb3df@nixpkgs.nixlore.dev>
In-Reply-To: <444886@nixpkgs.nixlore.dev>
References: <444886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444886/commits/de1e5f1eb3df1155f350d6da0c8a80cad3513d23
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zostera/django-bootstrap5/compare/v25.1...v25.2

Changelog: https://github.com/zostera/django-bootstrap5/blob/v25.2/CHANGELOG.md
---
 .../python-modules/django-bootstrap5/default.nix  | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/django-bootstrap5/default.nix b/pkgs/development/python-modules/django-bootstrap5/default.nix
index 4f90dc026c23..a3a67ada4c95 100644
--- a/pkgs/development/python-modules/django-bootstrap5/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap5/default.nix
@@ -4,29 +4,26 @@
   buildPythonPackage,
   django,
   fetchFromGitHub,
-  hatchling,
   jinja2,
   pillow,
   pytest-django,
   pytestCheckHook,
-  pythonOlder,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "django-bootstrap5";
-  version = "25.1";
+  version = "25.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "zostera";
     repo = "django-bootstrap5";
-    rev = "v${version}";
-    hash = "sha256-5VYw9Kq33/YFW9mFzkFzhrxavfx6r/CtC1SJhZbanhg=";
+    tag = "v${version}";
+    hash = "sha256-aqP2IkAkZsw5vbQxhiy9L3giSgb0seub9gsxPTajiXo=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [ uv-build ];
 
   dependencies = [ django ];
 
@@ -57,7 +54,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Bootstrap 5 integration with Django";
     homepage = "https://github.com/zostera/django-bootstrap5";
-    changelog = "https://github.com/zostera/django-bootstrap5/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/zostera/django-bootstrap5/blob/${src.tag}/CHANGELOG.md";
     license = licenses.bsd3;
     maintainers = with maintainers; [ netali ];
   };
