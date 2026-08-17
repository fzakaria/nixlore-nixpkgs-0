From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.volkswagencarnet: 5.4.11 -> 5.5.1
Date: Mon, 17 Aug 2026 17:03:53 +0000
Message-ID: <553676.patch.87a1d9758aa1@nixpkgs.nixlore.dev>
In-Reply-To: <553676@nixpkgs.nixlore.dev>
References: <553676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553676/commits/87a1d9758aa17d9d1406477c88afc65efaf123bb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robinostlund/volkswagencarnet/compare/v5.4.11...v5.5.1

Changelog: https://github.com/robinostlund/volkswagencarnet/releases/tag/v5.5.1
---
 .../python-modules/volkswagencarnet/default.nix       | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volkswagencarnet/default.nix b/pkgs/development/python-modules/volkswagencarnet/default.nix
index 75b3e3c81051..7a3369fe1fde 100644
--- a/pkgs/development/python-modules/volkswagencarnet/default.nix
+++ b/pkgs/development/python-modules/volkswagencarnet/default.nix
@@ -5,6 +5,7 @@
   setuptools-scm,
   aiohttp,
   beautifulsoup4,
+  json5,
   lxml,
   pyjwt,
   freezegun,
@@ -14,17 +15,22 @@
 
 buildPythonPackage rec {
   pname = "volkswagencarnet";
-  version = "5.4.11";
+  version = "5.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robinostlund";
     repo = "volkswagencarnet";
     tag = "v${version}";
-    hash = "sha256-Ria6+dlxV0VA7zXb1eL0TgblxlUjRTYYgDaj/727eCA=";
+    hash = "sha256-0jjshQOqrqks0M3b6wXcF50iHZG7RmWSWvUt/Vsjtp8=";
   };
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=84.0.0" setuptools \
+      --replace-fail "setuptools_scm>=10.2.1" setuptools_scm \
+      --replace-fail "wheel>=0.48.0" wheel
+
     substituteInPlace tests/conftest.py \
       --replace-fail 'pytest_plugins = ["pytest_cov"]' 'pytest_plugins = []'
   '';
@@ -34,6 +40,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     beautifulsoup4
+    json5
     lxml
     pyjwt
   ];
