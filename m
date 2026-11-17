From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.twentemilieu: migrate to pyprojectVersionPatchHook
Date: Tue, 17 Nov 2026 22:44:50 +0000
Message-ID: <589667.patch.071af73dc8f0@nixpkgs.nixlore.dev>
In-Reply-To: <589667@nixpkgs.nixlore.dev>
References: <589667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589667/commits/071af73dc8f01981b058a2d9ef2499948db62160
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twentemilieu/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/twentemilieu/default.nix b/pkgs/development/python-modules/twentemilieu/default.nix
index 8ac67704bfed..0b210d5ea34c 100644
--- a/pkgs/development/python-modules/twentemilieu/default.nix
+++ b/pkgs/development/python-modules/twentemilieu/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
@@ -28,14 +29,10 @@ buildPythonPackage (finalAttrs: {
 
   patches = [ ./typer-0-27-2.patch ];
 
-  postPatch = ''
-    # Upstream is creating GitHub releases without version
-    substituteInPlace pyproject.toml \
-      --replace '"0.0.0"' '"${finalAttrs.version}"'
-  '';
-
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     yarl
