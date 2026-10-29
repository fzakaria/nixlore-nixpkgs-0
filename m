From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lief: use installer instead of pip
Date: Thu, 29 Oct 2026 13:34:58 +0000
Message-ID: <580509.patch.a889f9ce7ed1@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509/commits/a889f9ce7ed1989f3879136ae9d80370b24fb809
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lief is a dependency of python3Packages.pip
---
 pkgs/by-name/li/lief/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lief/package.nix b/pkgs/by-name/li/lief/package.nix
index 82ea25a01c56..fecb0a9206f2 100644
--- a/pkgs/by-name/li/lief/package.nix
+++ b/pkgs/by-name/li/lief/package.nix
@@ -16,8 +16,7 @@ let
   pyEnv = python3.withPackages (ps: [
     ps.setuptools
     ps.tomli
-    ps.pip
-    ps.setuptools
+    ps.installer
   ]);
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -53,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
       python
       build
       pathspec
-      pip
       pydantic
       scikit-build-core
     ];
@@ -74,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = lib.optionalString withPython ''
     pushd ../api/python
-    ${pyEnv.interpreter} -m pip install --prefix $py dist/*.whl
+    ${pyEnv.interpreter} -m installer --prefix $py dist/*.whl
     popd
   '';
 
