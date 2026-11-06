From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.govee-local-api: 3.1.0 -> 3.3.1
Date: Fri, 06 Nov 2026 01:23:53 +0000
Message-ID: <583840.patch.b4bb1268838b@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/b4bb1268838ba3523cd6839ab4937b4015769192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Galorhallen/govee-local-api/compare/v3.1.0...v3.3.1

Changelog: https://github.com/Galorhallen/govee-local-api/releases/tag/v3.3.1
---
 .../python-modules/govee-local-api/default.nix      | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/govee-local-api/default.nix b/pkgs/development/python-modules/govee-local-api/default.nix
index 5b8788ff3541..ade27e6afd4a 100644
--- a/pkgs/development/python-modules/govee-local-api/default.nix
+++ b/pkgs/development/python-modules/govee-local-api/default.nix
@@ -3,29 +3,28 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
   pytestCheckHook,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "govee-local-api";
-  version = "3.1.0";
+  version = "3.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Galorhallen";
     repo = "govee-local-api";
     tag = "v${version}";
-    hash = "sha256-0MrT99GbtBrYkKxathl51YvaKnyflNQgwnp8JP1zrRc=";
+    hash = "sha256-JjrO9lOIrkp595+O6usa8wVrKmWyoywHEeIOP5HxL0Q=";
   };
 
   postPatch = ''
-    # dont depend on poetry at runtime
-    # https://github.com/Galorhallen/govee-local-api/pull/75/files#r1943826599
-    sed -i '/poetry = "^1.8.5"/d' pyproject.toml
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.30,<0.12" "uv_build"
   '';
 
-  build-system = [ poetry-core ];
+  build-system = [ uv-build ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
