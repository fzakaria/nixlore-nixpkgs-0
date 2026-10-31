From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.scim2-server: 0.1.9 -> 0.8.5
Date: Sat, 31 Oct 2026 18:52:17 +0000
Message-ID: <581494.patch.380a12611e1f@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/380a12611e1f146646b8584362dd8b6aea46acec
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-scim/scim2-server/compare/0.1.9...0.8.5

Changelog: https://github.com/python-scim/scim2-server/releases/tag/0.8.5
---
 .../python-modules/scim2-server/default.nix   | 43 +++++++++++++------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-server/default.nix b/pkgs/development/python-modules/scim2-server/default.nix
index 12fe4d1951c3..815c952d68e8 100644
--- a/pkgs/development/python-modules/scim2-server/default.nix
+++ b/pkgs/development/python-modules/scim2-server/default.nix
@@ -3,53 +3,68 @@
   buildPythonPackage,
   fetchFromGitHub,
   uv-build,
-  scim2-filter-parser,
   scim2-models,
-  werkzeug,
+  precis-i18n,
+  cryptography,
   pytestCheckHook,
-  httpx,
+  httpx2,
   time-machine,
+  aiosqlite,
+  scim2-client,
+  scim2-tester,
+  werkzeug,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "scim2-server";
-  version = "0.1.9";
+  version = "0.8.5";
 
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-scim";
     repo = "scim2-server";
-    tag = version;
-    hash = "sha256-wXs7E+7jke2y7Rndek4mj7jdhizNJPHpd16DafaY5+w=";
+    tag = finalAttrs.version;
+    hash = "sha256-ZPhRwCLcpegKI+/wsTML4Xk/PQq/0maip1272FXsr1U=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.8.9,<0.9.0' 'uv_build'
+      --replace-fail 'uv_build>=0.12.13,<0.14.0' 'uv_build'
   '';
 
   build-system = [ uv-build ];
 
   dependencies = [
-    scim2-filter-parser
     scim2-models
-    werkzeug
   ];
 
+  optional-dependencies = {
+    precis = [ precis-i18n ];
+    cursor = [ cryptography ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
-    httpx
+    httpx2
     time-machine
-  ];
+    aiosqlite
+    scim2-client
+    (scim2-tester.overridePythonAttrs {
+      # Avoid circular dependency
+      doCheck = false;
+    })
+    werkzeug
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "scim2_server" ];
 
   meta = {
     description = "Lightweight SCIM2 server prototype";
     homepage = "https://github.com/python-scim/scim2-server";
-    changelog = "https://github.com/python-scim/scim2-server/releases/tag/${version}";
+    changelog = "https://github.com/python-scim/scim2-server/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ erictapen ];
   };
-}
+})
