From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] brutalmaze: pin to Python 3.12
Date: Thu, 01 Jan 2026 15:26:45 +0000
Message-ID: <475917.patch.0357814159c6@nixpkgs.nixlore.dev>
In-Reply-To: <475917@nixpkgs.nixlore.dev>
References: <475917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475917/commits/0357814159c64c73a5116bec4e29dd3830ba2dc2
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/br/brutalmaze/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/br/brutalmaze/package.nix b/pkgs/by-name/br/brutalmaze/package.nix
index fd7341aae392..4553285e0453 100644
--- a/pkgs/by-name/br/brutalmaze/package.nix
+++ b/pkgs/by-name/br/brutalmaze/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
   fetchFromSourcehut,
-  python3Packages,
+  python312Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
+python312Packages.buildPythonApplication rec {
   pname = "brutalmaze";
   version = "1.1.1";
   format = "pyproject";
-  disabled = python3Packages.pythonOlder "3.7";
+  disabled = python312Packages.pythonOlder "3.7";
 
   src = fetchFromSourcehut {
     owner = "~cnx";
@@ -17,11 +17,11 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1m105iq378mypj64syw59aldbm6bj4ma4ynhc50gafl656fabg4y";
   };
 
-  nativeBuildInputs = with python3Packages; [
+  nativeBuildInputs = with python312Packages; [
     flit-core
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = with python312Packages; [
     loca
     palace
     pygame
