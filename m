From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-update: 1.16.0 -> 1.17.0
Date: Sun, 22 Nov 2026 13:49:20 +0000
Message-ID: <591736.patch.d164824ab9f0@nixpkgs.nixlore.dev>
In-Reply-To: <591736@nixpkgs.nixlore.dev>
References: <591736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591736/commits/d164824ab9f0413b0a3cbb69ad076c18480dae94
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Mic92/nix-update/releases/tag/v1.17.0
Diff: https://github.com/Mic92/nix-update/compare/v1.16.0...v1.17.0
---
 pkgs/by-name/ni/nix-update/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index 57ea5587e53a..62862eb3d349 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -11,17 +11,19 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nix-update";
-  version = "1.16.0";
+  version = "1.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nix-update";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LT66e5NtAJRp0E8QXKeePdTCNpH+CMvJNF1ayzBr4rw=";
+    hash = "sha256-TCOhUWb53V3nrJRD3JuADly1U9fNi0Z79QMcjhbefHg=";
   };
 
-  build-system = [ python3Packages.setuptools ];
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = [ python3Packages.ast-grep-py ];
 
   makeWrapperArgs = [
     "--prefix"
