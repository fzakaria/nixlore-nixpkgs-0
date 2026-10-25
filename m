From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pan-os-python: fix build
Date: Sun, 25 Oct 2026 09:13:56 +0000
Message-ID: <578696.patch.6c734cdfd3de@nixpkgs.nixlore.dev>
In-Reply-To: <578696@nixpkgs.nixlore.dev>
References: <578696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578696/commits/6c734cdfd3de5c7829c47088d2eb98e0fb9cdeda
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.13.1 replaced distutils' LooseVersion with its own implementation, so
the substitution switching it to packaging no longer matches. Drop it,
together with the packaging dependency that was only needed for it.

https://hydra.nixos.org/build/349728034

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/pan-os-python/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pan-os-python/default.nix b/pkgs/development/python-modules/pan-os-python/default.nix
index 6be40ffd4bc3..ac82b16aa973 100644
--- a/pkgs/development/python-modules/pan-os-python/default.nix
+++ b/pkgs/development/python-modules/pan-os-python/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  packaging,
   pan-python,
   poetry-core,
 }:
@@ -24,14 +23,9 @@ buildPythonPackage rec {
       --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api' \
       --replace-fail 'poetry>=0.12' 'poetry-core' \
       --replace-fail 'pan-python = "^0.17.0"' 'pan-python = "^0.25.0"'
-    substituteInPlace panos/__init__.py \
-      --replace-fail "from distutils.version import LooseVersion" "from packaging.version import Version as LooseVersion"
   '';
 
-  dependencies = [
-    packaging
-    pan-python
-  ];
+  dependencies = [ pan-python ];
 
   build-system = [ poetry-core ];
 
