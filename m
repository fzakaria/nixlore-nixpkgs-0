From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.denon-rs232: migrate to pyprojectVersionPatchHook
Date: Sat, 17 Oct 2026 07:23:14 +0000
Message-ID: <575161.patch.210d056d63cc@nixpkgs.nixlore.dev>
In-Reply-To: <575161@nixpkgs.nixlore.dev>
References: <575161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575161/commits/210d056d63cc93a7f2046f28aae40329eb98c10e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/denon-rs232/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/denon-rs232/default.nix b/pkgs/development/python-modules/denon-rs232/default.nix
index aa5448fdc167..8dbb4b49259d 100644
--- a/pkgs/development/python-modules/denon-rs232/default.nix
+++ b/pkgs/development/python-modules/denon-rs232/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-timeout,
   pytestCheckHook,
@@ -21,14 +22,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-PIYzoMa2FQhdZGLGc955RN5/Gd0Vk7K+UzUoc0Wv/uM=";
   };
 
-  build-system = [ uv-build ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"' \
       --replace-fail '"uv_build>=0.8.4,<0.9.0"' '"uv_build>=0.8.4"'
   '';
 
+  build-system = [ uv-build ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [ serialx ];
 
   nativeCheckInputs = [
