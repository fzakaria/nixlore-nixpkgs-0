From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clairvoyance: refactor
Date: Mon, 18 Aug 2025 18:16:42 +0000
Message-ID: <434784.patch.d757c6b02ae2@nixpkgs.nixlore.dev>
In-Reply-To: <434784@nixpkgs.nixlore.dev>
References: <434784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434784/commits/d757c6b02ae22f8a44176e53ec950b04ff72dd3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clairvoyance/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cl/clairvoyance/package.nix b/pkgs/by-name/cl/clairvoyance/package.nix
index 668df09dec20..858472216a05 100644
--- a/pkgs/by-name/cl/clairvoyance/package.nix
+++ b/pkgs/by-name/cl/clairvoyance/package.nix
@@ -7,7 +7,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "clairvoyance";
   version = "2.5.4";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nikitastupin";
@@ -18,11 +18,9 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [ "rich" ];
 
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
+  build-system = with python3.pkgs; [ poetry-core ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     aiohttp
     rich
   ];
@@ -37,9 +35,7 @@ python3.pkgs.buildPythonApplication rec {
       --replace 'asyncio = "^3.4.3"' ""
   '';
 
-  pythonImportsCheck = [
-    "clairvoyance"
-  ];
+  pythonImportsCheck = [ "clairvoyance" ];
 
   disabledTests = [
     # KeyError
@@ -48,10 +44,10 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = {
     description = "Tool to obtain GraphQL API schemas";
-    mainProgram = "clairvoyance";
     homepage = "https://github.com/nikitastupin/clairvoyance";
     changelog = "https://github.com/nikitastupin/clairvoyance/releases/tag/${src.tag}";
-    license = with lib.licenses; [ asl20 ];
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "clairvoyance";
   };
 }
