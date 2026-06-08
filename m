From: "Emilia Bopp" <contact@ebopp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.schwifty: fix version mismatch
Date: Mon, 08 Jun 2026 08:09:15 +0000
Message-ID: <529426.patch.c42507918165@nixpkgs.nixlore.dev>
In-Reply-To: <529426@nixpkgs.nixlore.dev>
References: <529426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529426/commits/c425079181651009be86e2f9986f2ad2c2a521e6
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Versions on PyPI and GitHub are inconsistent as PyPI cannot faithfully
represent schwifty's CalVer scheme, in particular leading zeros in the
month. Therefore we treat them as separate, independent version numbers.

fixes #514132
---
 pkgs/development/python-modules/schwifty/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/schwifty/default.nix b/pkgs/development/python-modules/schwifty/default.nix
index ba5cb0e4ee65..e33dddaca7d3 100644
--- a/pkgs/development/python-modules/schwifty/default.nix
+++ b/pkgs/development/python-modules/schwifty/default.nix
@@ -23,11 +23,14 @@
 
 buildPythonPackage rec {
   pname = "schwifty";
-  version = "2026.1.0";
+  version = "2026.01.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit pname;
+    # The version is different missing leading zeros in the CalVer month.
+    # This is due to PyPI's normalization of integers
+    version = "2026.1.0";
     hash = "sha256-VhZBQDAewy23iyMfli9Xsf1zIAKO6Q38OWNEOW9pdJg=";
   };
 
