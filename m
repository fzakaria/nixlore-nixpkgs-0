From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipdeptree: remove superfluous patchelf dependency
Date: Sun, 22 Nov 2026 01:58:44 +0000
Message-ID: <591557.patch.744ad401f04f@nixpkgs.nixlore.dev>
In-Reply-To: <591557@nixpkgs.nixlore.dev>
References: <591557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591557/commits/744ad401f04f51cdc841abf02b3ce8a041738a18
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pipdeptree/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
index 26b36386d0c0..778bdadbaf72 100644
--- a/pkgs/development/python-modules/pipdeptree/default.nix
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -12,7 +12,6 @@
   nab-project,
   nab,
   ninja,
-  patchelf,
   pytest-mock,
   pytestCheckHook,
   python-sbom,
@@ -41,14 +40,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-iLeSUqvGf0MsrpQOV52p3uqN9TlW0g71LIxBEqEU8zg=";
   };
 
-  # We remove patchelf from the pyproject.toml because we don't package the
-  # python package (which just contains the executable).
-  # We provide the executable in nativeBuildInputs below.
   postPatch = ''
     patchShebangs tools
 
     substituteInPlace pyproject.toml \
-      --replace-fail "meson-python>=0.22.1" "meson-python" \
       --replace-fail "\"patchelf>=0.11; sys_platform=='linux'\"," ""
   '';
 
@@ -56,9 +51,6 @@ buildPythonPackage (finalAttrs: {
     cargo
     rustc
     rustPlatform.cargoSetupHook
-  ]
-  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
-    patchelf
   ];
 
   build-system = [
