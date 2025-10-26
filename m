From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] python3Packages.zope-configuration: 6.0 -> 7.0
Date: Sun, 26 Oct 2025 01:34:25 +0000
Message-ID: <455685.patch.f0537b4bc469@nixpkgs.nixlore.dev>
In-Reply-To: <455685@nixpkgs.nixlore.dev>
References: <455685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455685/commits/f0537b4bc4699b408f3fb9b8775ebeac7f1dc82a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/zope.configuration/compare/6.0...7.0

Changelog: https://github.com/zopefoundation/zope.configuration/blob/7.0/CHANGES.rst
---
 .../python-modules/zope-configuration/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zope-configuration/default.nix b/pkgs/development/python-modules/zope-configuration/default.nix
index bd10c096a65e..99cf1f2e4ea7 100644
--- a/pkgs/development/python-modules/zope-configuration/default.nix
+++ b/pkgs/development/python-modules/zope-configuration/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage rec {
   pname = "zope-configuration";
-  version = "6.0";
+  version = "7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.configuration";
     tag = version;
-    hash = "sha256-dkEVIHaXk/oP4uYYzI1hgSnPZXBMDjDu97zmOXnj9NA=";
+    hash = "sha256-G87VAEqMxF5Y3LuDJnDcOox5+ngJuRhUGSj9K8c3mYY=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools < 74" "setuptools"
+      --replace-fail "setuptools ==" "setuptools >="
   '';
 
   build-system = [ setuptools ];
