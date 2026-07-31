From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-bootstrap3: 26.1 -> 26.2
Date: Fri, 31 Jul 2026 11:09:51 +0000
Message-ID: <547716.patch.3efb1e228984@nixpkgs.nixlore.dev>
In-Reply-To: <547716@nixpkgs.nixlore.dev>
References: <547716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547716/commits/3efb1e2289844e4f65e44d8c4cab576347d1399f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zostera/django-bootstrap3/blob/v26.2/CHANGELOG.md
---
 .../python-modules/django-bootstrap3/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-bootstrap3/default.nix b/pkgs/development/python-modules/django-bootstrap3/default.nix
index de8f72449231..a8c853dbe55b 100644
--- a/pkgs/development/python-modules/django-bootstrap3/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap3/default.nix
@@ -16,19 +16,19 @@
 
 buildPythonPackage rec {
   pname = "django-bootstrap3";
-  version = "26.1";
+  version = "26.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zostera";
     repo = "django-bootstrap3";
     tag = "v${version}";
-    hash = "sha256-DpdgwG+4We/r3NZ50no/SurEtL1BkB3P0nMv8KRj+GY=";
+    hash = "sha256-vK7JDIR3Ts0xRj5qZwEDmjJRJuHMnb/SDhlm/FpCcvc=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.6,<0.10.0" uv_build
+      --replace-fail "uv_build>=0.9.6,<0.13.0" uv_build
   '';
 
   build-system = [ uv-build ];
