From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.forecast-solar: 5.0.1 -> 6.0.0
Date: Thu, 03 Dec 2026 01:24:53 +0000
Message-ID: <596878.patch.f7b3b56aec4b@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/f7b3b56aec4b254ded1c8e73a80641e686531c9b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/forecast_solar/compare/v5.0.1...v6.0.0

Changelog: https://github.com/home-assistant-libs/forecast_solar/releases/tag/v6.0.0
---
 .../python-modules/forecast-solar/default.nix          | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/forecast-solar/default.nix b/pkgs/development/python-modules/forecast-solar/default.nix
index ef104fc6f244..3b021b248397 100644
--- a/pkgs/development/python-modules/forecast-solar/default.nix
+++ b/pkgs/development/python-modules/forecast-solar/default.nix
@@ -2,39 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  aiodns,
   aiohttp,
   aresponses,
-  poetry-core,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-freezer,
   pytestCheckHook,
   syrupy,
+  uv-build,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "forecast-solar";
-  version = "5.0.1";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "forecast_solar";
     tag = "v${version}";
-    hash = "sha256-fvmi5kwVAScVlGpxutjH8nl0lJx/VnQEVoj9a1UY7r4=";
+    hash = "sha256-7UOkk4u4fSRyNEH9dA0qQxNZQjIIVqrnOnNOEQB1mYc=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ uv-build ];
 
   nativeBuildInputs = [
     pyprojectVersionPatchHook
   ];
 
   dependencies = [
-    aiodns
     aiohttp
     yarl
   ];
