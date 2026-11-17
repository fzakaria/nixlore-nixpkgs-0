From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.easyenergy: migrate to pyprojectVersionPatchHook
Date: Tue, 17 Nov 2026 22:44:47 +0000
Message-ID: <589667.patch.31c0ef012735@nixpkgs.nixlore.dev>
In-Reply-To: <589667@nixpkgs.nixlore.dev>
References: <589667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589667/commits/31c0ef0127356cdc86094d7a170324828f85ef1a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/easyenergy/default.nix            | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/easyenergy/default.nix b/pkgs/development/python-modules/easyenergy/default.nix
index 13e5c9134e36..87e53510a6f3 100644
--- a/pkgs/development/python-modules/easyenergy/default.nix
+++ b/pkgs/development/python-modules/easyenergy/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   mashumaro,
   poetry-core,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-freezer,
@@ -27,18 +28,15 @@ buildPythonPackage rec {
     hash = "sha256-GzsTAm5D0DVQ7OHfsCwn7Jdv1K1rEhz3KGuERRlTEmI=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace '"0.0.0"' '"${version}"'
-  '';
-
-  build-system = [ poetry-core ];
-
   pythonRelaxDeps = [
     "aiohttp"
     "mashumaro"
   ];
 
+  build-system = [ poetry-core ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     mashumaro
