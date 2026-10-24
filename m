From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.peblar: migrate to pyprojectVersionPatchHook
Date: Sat, 24 Oct 2026 22:00:57 +0000
Message-ID: <578532.patch.3d38c6602933@nixpkgs.nixlore.dev>
In-Reply-To: <578532@nixpkgs.nixlore.dev>
References: <578532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578532/commits/3d38c66029337ce3e41fde46b99d84ef756e32b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peblar/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/peblar/default.nix b/pkgs/development/python-modules/peblar/default.nix
index f8efdf8e4569..07a1dbdcf246 100644
--- a/pkgs/development/python-modules/peblar/default.nix
+++ b/pkgs/development/python-modules/peblar/default.nix
@@ -8,6 +8,7 @@
   mashumaro,
   orjson,
   poetry-core,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
@@ -35,14 +36,10 @@ buildPythonPackage rec {
     ./typer-0.26.patch
   ];
 
-  postPatch = ''
-    # Upstream doesn't set a version for GitHub releases
-    substituteInPlace pyproject.toml \
-      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
-  '';
-
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     awesomeversion
