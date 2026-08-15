From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.lookyloo-models: 0.3.0 -> 0.3.1
Date: Sat, 15 Aug 2026 20:14:20 +0000
Message-ID: <553093.patch.4282f6342b35@nixpkgs.nixlore.dev>
In-Reply-To: <553093@nixpkgs.nixlore.dev>
References: <553093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553093/commits/4282f6342b358bb9b53805a2e6f9c202459f3d08
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Lookyloo/lookyloo-models/releases/tag/vv0.3.1
---
 .../python-modules/lookyloo-models/default.nix         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lookyloo-models/default.nix b/pkgs/development/python-modules/lookyloo-models/default.nix
index 165b044b8d9d..0e8f12f4daae 100644
--- a/pkgs/development/python-modules/lookyloo-models/default.nix
+++ b/pkgs/development/python-modules/lookyloo-models/default.nix
@@ -11,19 +11,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lookyloo-models";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "lookyloo-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SoP6eRCoPFSNUHQI31JRteZ8tKHluX58rlPcmyOTTpc=";
+    hash = "sha256-x0F9N6S6yHaOcppfZNRu0r1sgijtvqJEcBs0IAcoG6E=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.11,<0.12" "uv_build"
+      --replace-fail "uv_build>=0.12,<0.13" "uv_build"
   '';
 
   pythonRelaxDeps = [ "pydantic" ];
@@ -45,8 +45,8 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Set of models representing data passed around across the toolchain";
     homepage = "https://github.com/Lookyloo/lookyloo-models";
-    # https://github.com/Lookyloo/lookyloo-models/issues/2
-    license = lib.licenses.unfree;
+    changelog = "https://github.com/Lookyloo/lookyloo-models/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
 })
