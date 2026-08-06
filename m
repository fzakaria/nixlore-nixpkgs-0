From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.aioesphomeapi: 45.6.1 -> 45.12.0
Date: Thu, 06 Aug 2026 00:55:22 +0000
Message-ID: <549709.patch.d51bc2c65269@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709/commits/d51bc2c65269636d50e59d24a553b12ba53a6830
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/aioesphomeapi/releases/tag/v45.6.2
https://github.com/esphome/aioesphomeapi/releases/tag/v45.7.0
https://github.com/esphome/aioesphomeapi/releases/tag/v45.8.0
https://github.com/esphome/aioesphomeapi/releases/tag/v45.9.0
https://github.com/esphome/aioesphomeapi/releases/tag/v45.10.0
https://github.com/esphome/aioesphomeapi/releases/tag/v45.10.1
https://github.com/esphome/aioesphomeapi/releases/tag/v45.10.2
https://github.com/esphome/aioesphomeapi/releases/tag/v45.10.3
https://github.com/esphome/aioesphomeapi/releases/tag/v45.11.0
https://github.com/esphome/aioesphomeapi/releases/tag/v45.12.0
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index aa0a16cb4165..91a510d5dc06 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -27,20 +27,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioesphomeapi";
-  version = "45.6.1"; # must track the major version that home-assistant pins
+  version = "45.12.0"; # must track the major version that home-assistant pins
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "aioesphomeapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pjpc3lHORiFID5spq8x0cH1JUdee8CJHUDxdP9pC3RA=";
+    hash = "sha256-ZpIkpRYZJjPhR23f5OkQSxIZ12a2PGw6ExtgEZ79brQ=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=82.0.1" setuptools \
-      --replace-fail "Cython>=3.2.6" Cython
+      --replace-fail "setuptools>=83.0.0" setuptools \
+      --replace-fail "Cython>=3.2.9" Cython
   '';
 
   build-system = [
