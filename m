From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.twentemilieu migrate to pyprojectVersionPatchHook
Date: Sat, 24 Oct 2026 22:12:21 +0000
Message-ID: <578537.patch.886002c7ab1b@nixpkgs.nixlore.dev>
In-Reply-To: <578537@nixpkgs.nixlore.dev>
References: <578537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578537/commits/886002c7ab1b35709592bfb4a002a736bf28d5ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twentemilieu/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/twentemilieu/default.nix b/pkgs/development/python-modules/twentemilieu/default.nix
index 8b421f65bdad..81e3d5ee1d66 100644
--- a/pkgs/development/python-modules/twentemilieu/default.nix
+++ b/pkgs/development/python-modules/twentemilieu/default.nix
@@ -6,6 +6,7 @@
   click,
   fetchFromGitHub,
   poetry-core,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
@@ -27,14 +28,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-RSUKluCE66oA0QbPlJ3niIuewvBxPmj18ZCUBNCFr4o=";
   };
 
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
