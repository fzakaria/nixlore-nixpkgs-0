From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.google-air-quality-api: migrate to pyprojectVersionPatchHook
Date: Tue, 18 Aug 2026 19:11:40 +0000
Message-ID: <554025.patch.53bec670d473@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/53bec670d4733e77b11433b62961c03d79b678dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-air-quality-api/default.nix     | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-air-quality-api/default.nix b/pkgs/development/python-modules/google-air-quality-api/default.nix
index ad8c192ab24b..fb137d552b54 100644
--- a/pkgs/development/python-modules/google-air-quality-api/default.nix
+++ b/pkgs/development/python-modules/google-air-quality-api/default.nix
@@ -7,6 +7,7 @@
   mashumaro,
   poetry-core,
   poetry-dynamic-versioning,
+  pyprojectVersionPatchHook,
   pytest-aiohttp,
   pytest-asyncio,
   pytest-cov-stub,
@@ -27,16 +28,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-hgdK7Rrw/iELRE+vSuwsRUzLDT8qE2Dhxqd4bAgxays=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
-  '';
-
   build-system = [
     poetry-core
     poetry-dynamic-versioning
   ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     aiohttp
     mashumaro
