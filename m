From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.django-taggit: use sitePackages for python install path
Date: Mon, 26 Oct 2026 15:23:23 +0000
Message-ID: <579272.patch.190990e33464@nixpkgs.nixlore.dev>
In-Reply-To: <579272@nixpkgs.nixlore.dev>
References: <579272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579272/commits/190990e334643ff5c2bffdfc07c1b776950bcc40
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-taggit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-taggit/default.nix b/pkgs/development/python-modules/django-taggit/default.nix
index c6d457efb684..0975912cfb41 100644
--- a/pkgs/development/python-modules/django-taggit/default.nix
+++ b/pkgs/development/python-modules/django-taggit/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     rm -r taggit
     # Replace directory of locale
     substituteInPlace tests/test_utils.py \
-      --replace-fail 'os.path.dirname(__file__), ".."' "\"$out/lib/python${lib.versions.majorMinor python.version}/site-packages/\""
+      --replace-fail 'os.path.dirname(__file__), ".."' "\"$out/${python.sitePackages}/\""
     ${python.interpreter} -m django test --settings=tests.settings
   '';
 
