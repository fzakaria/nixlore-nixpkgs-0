From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whirlpool-sixth-sense: 2.1.0 -> 2.1.1
Date: Sat, 24 Oct 2026 19:52:22 +0000
Message-ID: <578474.patch.eb430e1e8e58@nixpkgs.nixlore.dev>
In-Reply-To: <578474@nixpkgs.nixlore.dev>
References: <578474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578474/commits/eb430e1e8e58e2914cae02d333c3e67bb56ec1df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abmantis/whirlpool-sixth-sense/compare/2.1.0...2.1.1

Changelog: https://github.com/abmantis/whirlpool-sixth-sense/releases/tag/2.1.1
---
 .../python-modules/whirlpool-sixth-sense/default.nix       | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
index 23a4dfaea958..6238a0fd8752 100644
--- a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
+++ b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
@@ -8,6 +8,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   paho-mqtt,
+  pythonOlder,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-mock,
@@ -18,14 +19,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "whirlpool-sixth-sense";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.14";
+
   src = fetchFromGitHub {
     owner = "abmantis";
     repo = "whirlpool-sixth-sense";
     tag = finalAttrs.version;
-    hash = "sha256-D7rI4FEBXhx4czY/JTgjga1lW1WLSCV9d+5N2js2t3E=";
+    hash = "sha256-s3chUYo3rMWLnDYioI3kPrd5GLERtnMihfWh6eqgI0Q=";
   };
 
   build-system = [ setuptools ];
