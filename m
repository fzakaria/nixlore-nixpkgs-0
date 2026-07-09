From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 5.31.1 -> 5.33.0
Date: Thu, 09 Jul 2026 11:36:03 +0000
Message-ID: <539957.patch.56c362a1e502@nixpkgs.nixlore.dev>
In-Reply-To: <539957@nixpkgs.nixlore.dev>
References: <539957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539957/commits/56c362a1e5023a3c4b451f7d8ff20f348255e3c0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prowler-cloud/prowler/compare/5.31.1...5.33.0

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/5.33.0
---
 pkgs/by-name/pr/prowler/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index 194c1b5e3792..77e613c84c45 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -1,12 +1,13 @@
 {
   lib,
   fetchFromGitHub,
+  kingfisher,
   python3Packages,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "prowler";
-  version = "5.31.1";
+  version = "5.33.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -15,11 +16,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "prowler-cloud";
     repo = "prowler";
     tag = finalAttrs.version;
-    hash = "sha256-V3kPj3gtS8ZkeU/rBaTPaOdfWvYI70jAi52kCX0m/jg=";
+    hash = "sha256-dx4/AmV+K4YH9gqjznMNJcVv0MZ5Qt/Lelw6ErbHgt8=";
   };
 
   pythonRelaxDeps = true;
 
+  pythonRemoveDeps = [ "kingfisher-bin" ];
+
   build-system = with python3Packages; [ hatchling ];
 
   dependencies = with python3Packages; [
@@ -107,6 +110,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     uuid6
   ];
 
+  postFixup = ''
+    wrapProgram $out/bin/prowler --prefix PATH : "${lib.makeBinPath [ kingfisher ]}"
+  '';
+
   pythonImportsCheck = [ "prowler" ];
 
   meta = {
