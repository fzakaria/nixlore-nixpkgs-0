From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylsp-rope: 0.1.17 -> 0.1.18
Date: Tue, 17 Nov 2026 08:49:40 +0000
Message-ID: <589404.patch.6c1f07c558d9@nixpkgs.nixlore.dev>
In-Reply-To: <589404@nixpkgs.nixlore.dev>
References: <589404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589404/commits/6c1f07c558d906512acd4046230834b46396ebcd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylsp-rope/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pylsp-rope/default.nix b/pkgs/development/python-modules/pylsp-rope/default.nix
index f76acf729f09..f8efe9463764 100644
--- a/pkgs/development/python-modules/pylsp-rope/default.nix
+++ b/pkgs/development/python-modules/pylsp-rope/default.nix
@@ -14,16 +14,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pylsp-rope";
-  version = "0.1.17";
+  version = "0.1.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-rope";
     repo = "pylsp-rope";
-    tag = version;
-    hash = "sha256-gEmSZQZ2rtSljN8USsUiqsP2cr54k6kwvsz8cjam9dU=";
+    tag = finalAttrs.version;
+    hash = "sha256-WqjRHSsCMdsZ0uWcfHgx8O/LHOR3blW8yVKEQZtfvqs=";
   };
 
   build-system = [
@@ -42,8 +42,8 @@ buildPythonPackage rec {
   meta = {
     description = "Extended refactoring capabilities for Python LSP Server using Rope";
     homepage = "https://github.com/python-rope/pylsp-rope";
-    changelog = "https://github.com/python-rope/pylsp-rope/releases/tag/${version}";
+    changelog = "https://github.com/python-rope/pylsp-rope/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
