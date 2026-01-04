From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/69] autotrash: use finalAttrs
Date: Sun, 04 Jan 2026 23:17:40 +0000
Message-ID: <476981.patch.958b88cca6a9@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/958b88cca6a9a09c77114bf38aff8df03b7eb318
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotrash/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/au/autotrash/package.nix b/pkgs/by-name/au/autotrash/package.nix
index ff11b549a12c..7f0cf37c2b89 100644
--- a/pkgs/by-name/au/autotrash/package.nix
+++ b/pkgs/by-name/au/autotrash/package.nix
@@ -6,7 +6,7 @@
   installShellFiles,
 }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonPackage (finalAttrs: {
   pname = "autotrash";
   version = "0.4.7";
   pyproject = true;
@@ -14,13 +14,13 @@ python3Packages.buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "bneijt";
     repo = "autotrash";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-qMU3jjBL5+fd9vKX5BIqES5AM8D/54aBOmdHFiBtfEo=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
   '';
 
   build-system = [ python3Packages.poetry-core ];
@@ -41,11 +41,11 @@ python3Packages.buildPythonPackage rec {
     description = "Tool to automatically purge old trashed files";
     license = lib.licenses.gpl3Plus;
     homepage = "https://bneijt.nl/pr/autotrash";
-    changelog = "https://github.com/bneijt/autotrash/releases/tag/${version}";
+    changelog = "https://github.com/bneijt/autotrash/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [
       sigmanificient
       mithicspirit
     ];
     mainProgram = "autotrash";
   };
-}
+})
