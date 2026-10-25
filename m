From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-overseerr: migrate to finalAttrs
Date: Sun, 25 Oct 2026 09:49:32 +0000
Message-ID: <578723.patch.e1fbcda142de@nixpkgs.nixlore.dev>
In-Reply-To: <578723@nixpkgs.nixlore.dev>
References: <578723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578723/commits/e1fbcda142de69b9f6de07ac3eb88067ebebf80d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-overseerr/default.nix      | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-overseerr/default.nix b/pkgs/development/python-modules/python-overseerr/default.nix
index b9c44aae59f7..d5c7e443f463 100644
--- a/pkgs/development/python-modules/python-overseerr/default.nix
+++ b/pkgs/development/python-modules/python-overseerr/default.nix
@@ -15,7 +15,7 @@
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-overseerr";
   version = "0.9.0";
   pyproject = true;
@@ -23,13 +23,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-overseerr";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-9sJWglF1EqwXG0Cj1hOtNE2dYTmxIZoVWHYT5I4RQu0=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   build-system = [ poetry-core ];
 
@@ -53,8 +51,8 @@ buildPythonPackage rec {
   meta = {
     description = "Client for Overseerr";
     homepage = "https://github.com/joostlek/python-overseerr";
-    changelog = "https://github.com/joostlek/python-overseerr/releases/tag/${src.tag}";
+    changelog = "https://github.com/joostlek/python-overseerr/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
