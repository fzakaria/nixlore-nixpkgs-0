From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.aiosendspin: use pyprojectVersionPatchHook
Date: Thu, 02 Jul 2026 17:38:19 +0000
Message-ID: <537886.patch.86ba5d4e9b92@nixpkgs.nixlore.dev>
In-Reply-To: <537886@nixpkgs.nixlore.dev>
References: <537886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537886/commits/86ba5d4e9b921dc4f659036bc0a97d444f705d6e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/aiosendspin/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 3f661ddceaa2..0fcad298b890 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pyprojectVersionPatchHook,
 
   # build-system
   setuptools,
@@ -39,11 +40,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-veX6MZSqEQb+tEqZTEgdCObLdaVPJEdTFW5Ivmb0TNQ=";
   };
 
-  # https://github.com/Sendspin/aiosendspin/blob/5.3.0/pyproject.toml#L27
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
-
     # too narrow timeouts, so remove pytest-timeout
     sed -i "/addopts/d" pyproject.toml
   '';
@@ -52,6 +49,11 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  nativeBuildInputs = [
+    # https://github.com/Sendspin/aiosendspin/blob/5.3.0/pyproject.toml#L27
+    pyprojectVersionPatchHook
+  ];
+
   dependencies = [
     aiohttp
     mashumaro
