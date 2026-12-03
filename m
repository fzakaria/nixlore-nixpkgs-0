From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.plexwebsocket: 0.0.14 -> 0.1.0
Date: Thu, 03 Dec 2026 01:25:18 +0000
Message-ID: <596878.patch.0b08a981b1b7@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/0b08a981b1b70206de7520c6dc5af59e4d9f3832
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jjlawren/python-plexwebsocket/compare/v0.0.14...v0.1.0

Changelog: https://github.com/jjlawren/python-plexwebsocket/releases/tag/v0.1.0
---
 .../python-modules/plexwebsocket/default.nix  | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/plexwebsocket/default.nix b/pkgs/development/python-modules/plexwebsocket/default.nix
index 5bed5b7d3eb0..5610686524ef 100644
--- a/pkgs/development/python-modules/plexwebsocket/default.nix
+++ b/pkgs/development/python-modules/plexwebsocket/default.nix
@@ -3,24 +3,34 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  pytestCheckHook,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "plexwebsocket";
-  version = "0.0.14";
-  format = "setuptools";
+  version = "0.1.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jjlawren";
     repo = "python-plexwebsocket";
     tag = "v${version}";
-    hash = "sha256-gT9RWpaR33ROs6ttjH2joNPi99Ng94Tp/R9eZY1eGZk=";
+    hash = "sha256-ni42nrJgGBRCKVxBOn0T85UNiube5kdNP3kQtjpHADE=";
   };
 
-  propagatedBuildInputs = [ aiohttp ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.9,<0.14' uv_build
+  '';
 
-  # Package does not include tests
-  doCheck = false;
+  build-system = [ uv-build ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "plexwebsocket" ];
 
