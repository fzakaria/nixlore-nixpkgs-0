From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.sqlite-migrate: modernize
Date: Sat, 11 Jul 2026 07:35:56 +0000
Message-ID: <540655.patch.9408bd6e7aa5@nixpkgs.nixlore.dev>
In-Reply-To: <540655@nixpkgs.nixlore.dev>
References: <540655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540655/commits/9408bd6e7aa564dde40ed4b5d7fb64c3a16980d9
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-tools-sqlite/default.nix          | 2 +-
 .../python-modules/sqlite-migrate/default.nix            | 9 +++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/llm-tools-sqlite/default.nix b/pkgs/development/python-modules/llm-tools-sqlite/default.nix
index ee2d2df02a67..11ae7b29cb1f 100644
--- a/pkgs/development/python-modules/llm-tools-sqlite/default.nix
+++ b/pkgs/development/python-modules/llm-tools-sqlite/default.nix
@@ -10,7 +10,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage (finalATtrs: {
+buildPythonPackage (finalAttrs: {
   pname = "llm-tools-sqlite";
   version = "0.1";
   pyproject = true;
diff --git a/pkgs/development/python-modules/sqlite-migrate/default.nix b/pkgs/development/python-modules/sqlite-migrate/default.nix
index 34e490010981..bf6f670e1d75 100644
--- a/pkgs/development/python-modules/sqlite-migrate/default.nix
+++ b/pkgs/development/python-modules/sqlite-migrate/default.nix
@@ -8,15 +8,16 @@
   sqlite-utils,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sqlite-migrate";
   version = "0.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "sqlite-migrate";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-0fU3yOujqc4mZS4XcsM9xH2iK9fFX5MUsmuc/o+I+nY=";
   };
 
@@ -34,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Simple database migration system for SQLite, based on sqlite-utils";
     homepage = "https://github.com/simonw/sqlite-migrate";
-    changelog = "https://github.com/simonw/sqlite-migrate/releases/tag/${version}";
+    changelog = "https://github.com/simonw/sqlite-migrate/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aldoborrero ];
   };
-}
+})
