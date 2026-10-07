From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.python-google-weather-api: 0.0.6 -> 0.0.8
Date: Wed, 07 Oct 2026 16:29:55 +0000
Message-ID: <571402.patch.f725f4250221@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/f725f42502217faacf0b9fc118f063516fc13057
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tronikos/python-google-weather-api/releases/tag/v0.0.8
---
 .../python-modules/python-google-weather-api/default.nix  | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-google-weather-api/default.nix b/pkgs/development/python-modules/python-google-weather-api/default.nix
index 4b24304ef9e2..49d9f5ee95f5 100644
--- a/pkgs/development/python-modules/python-google-weather-api/default.nix
+++ b/pkgs/development/python-modules/python-google-weather-api/default.nix
@@ -4,20 +4,22 @@
   fetchFromGitHub,
   lib,
   mashumaro,
+  pytest-aiohttp,
+  pytest-cov-stub,
   pytestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-google-weather-api";
-  version = "0.0.6";
+  version = "0.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "python-google-weather-api";
     tag = "v${version}";
-    hash = "sha256-Vbiw2fbSGBIBmM8siRSTSjt64ZM7k/HFv/V66dzY6B0=";
+    hash = "sha256-1vTE1fOYi8/bAuDX4RRVEthjRW0ADZCh8skvcspU/I4=";
   };
 
   build-system = [ setuptools ];
@@ -30,6 +32,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "google_weather_api" ];
 
   nativeCheckInputs = [
+    pytest-aiohttp
+    pytest-cov-stub
     pytestCheckHook
   ];
 
