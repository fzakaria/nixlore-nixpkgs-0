From: "Jonas Franke" <info@jonasfranke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jinja2-cli: add update script
Date: Wed, 09 Dec 2026 12:10:23 +0000
Message-ID: <599798.patch.6c96a09382e5@nixpkgs.nixlore.dev>
In-Reply-To: <599798@nixpkgs.nixlore.dev>
References: <599798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599798/commits/6c96a09382e507cd8d6c08c48efff6295b7db2d1
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jinja2-cli/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
index f39323844088..6fe7653386ff 100644
--- a/pkgs/by-name/ji/jinja2-cli/package.nix
+++ b/pkgs/by-name/ji/jinja2-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  nix-update-script,
   extras ? [
     "hjson"
     "json5"
@@ -13,13 +14,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "jinja2-cli";
-  version = "1.0.1";
+  version = "v1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mattrobenolt";
     repo = "jinja2-cli";
-    rev = "v${version}";
+    rev = version;
     hash = "sha256-VEAJ/HHAtWd2QqZLm32mIf0YwQ67weum1sI47sKz3Hs=";
   };
 
@@ -54,6 +55,8 @@ python3.pkgs.buildPythonApplication rec {
     yaml = [ pyyaml ];
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "CLI for Jinja2";
     homepage = "https://github.com/mattrobenolt/jinja2-cli";
