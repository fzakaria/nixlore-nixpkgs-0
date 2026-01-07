From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.pydeps: migrate to finalAttrs
Date: Wed, 07 Jan 2026 01:09:12 +0000
Message-ID: <477605.patch.602d7aa18c79@nixpkgs.nixlore.dev>
In-Reply-To: <477605@nixpkgs.nixlore.dev>
References: <477605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477605/commits/602d7aa18c791b31e56f36e9ea5ecad9faacb781
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydeps/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pydeps/default.nix b/pkgs/development/python-modules/pydeps/default.nix
index 41e4feb27eba..f4cc9687de19 100644
--- a/pkgs/development/python-modules/pydeps/default.nix
+++ b/pkgs/development/python-modules/pydeps/default.nix
@@ -10,7 +10,7 @@
   toml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pydeps";
   version = "3.0.2";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "thebjorn";
     repo = "pydeps";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ZHD8ux3GLm5OsTkaEZfix5zgsdbLHpIxVtwKByduEzk=";
   };
 
@@ -53,9 +53,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python module dependency visualization";
     homepage = "https://github.com/thebjorn/pydeps";
-    changelog = "https://github.com/thebjorn/pydeps/releases/tag/v${version}";
+    changelog = "https://github.com/thebjorn/pydeps/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "pydeps";
   };
-}
+})
