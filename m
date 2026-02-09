From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python314Packages.vbuild: migrate to finalAttrs
Date: Mon, 09 Feb 2026 00:20:25 +0000
Message-ID: <488530.patch.e6529f5da55a@nixpkgs.nixlore.dev>
In-Reply-To: <488530@nixpkgs.nixlore.dev>
References: <488530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488530/commits/e6529f5da55a1c1d5dc8bcc493aee1a6ab6694b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vbuild/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/vbuild/default.nix b/pkgs/development/python-modules/vbuild/default.nix
index d2328a3d1f8f..44159eac510b 100644
--- a/pkgs/development/python-modules/vbuild/default.nix
+++ b/pkgs/development/python-modules/vbuild/default.nix
@@ -8,7 +8,7 @@
   pythonAtLeast,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "vbuild";
   version = "0.8.2";
   pyproject = true;
@@ -16,14 +16,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "manatlan";
     repo = "vbuild";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-p9v1FiYn0cI+f/25hvjwm7eb1GqxXvNnmXBGwZe9fk0=";
   };
 
   postPatch = ''
     # Switch to poetry-core, patch can't be applied, https://github.com/manatlan/vbuild/pull/12
     substituteInPlace pyproject.toml \
-      --replace-fail 'version = "0.0.0"' 'version = "${version}"' \
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"' \
       --replace-fail 'requires = ["poetry>=0.12"]' 'requires = ["poetry-core>=1.0.0"]' \
       --replace-fail 'build-backend = "poetry.masonry.api"' 'build-backend = "poetry.core.masonry.api"'
     # https://github.com/manatlan/vbuild/commit/b9861bffd5d15491d5b5a4cb2a96bb71ceff0c35 is incomplete
@@ -61,8 +61,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to compile your VueJS components to standalone HTML/JS/CSS";
     homepage = "https://github.com/manatlan/vbuild";
-    changelog = "https://github.com/manatlan/vbuild/blob/${src.rev}/changelog.md";
+    changelog = "https://github.com/manatlan/vbuild/blob/${finalAttrs.src.rev}/changelog.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
