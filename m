From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hass-nabucasa: migrate to pyprojectVersionPatchHook
Date: Tue, 17 Nov 2026 21:00:42 +0000
Message-ID: <589633.patch.8b44fabdf9e2@nixpkgs.nixlore.dev>
In-Reply-To: <589633@nixpkgs.nixlore.dev>
References: <589633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589633/commits/8b44fabdf9e291eafd1950888cff9ec6a1c4dbba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 1a0a4862ede4..4978537ac0ce 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -14,6 +14,7 @@
   josepy,
   pycognito,
   pyjwt,
+  pyprojectVersionPatchHook,
   pytest-aiohttp,
   pytest-socket,
   pytest-timeout,
@@ -45,15 +46,14 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "0.0.0" "${finalAttrs.version}" \
       --replace-fail "timeout = 5" "timeout = 30"
   '';
 
+  pythonRelaxDeps = [ "acme" ];
+
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "acme"
-  ];
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   dependencies = [
     acme
