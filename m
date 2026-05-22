From: "XlNTARO" <dmitrolutianskiy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jedi-language-server: relax jedi dependency constraint
Date: Fri, 22 May 2026 20:47:24 +0000
Message-ID: <523148.patch.432d7c763296@nixpkgs.nixlore.dev>
In-Reply-To: <523148@nixpkgs.nixlore.dev>
References: <523148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523148/commits/432d7c76329604e00d565b6fec3bab5826c05742
X-GitHub-Login: Xlntaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #523129
---
 .../python-modules/jedi-language-server/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
index 05374f57690e..b57a534644f5 100644
--- a/pkgs/development/python-modules/jedi-language-server/default.nix
+++ b/pkgs/development/python-modules/jedi-language-server/default.nix
@@ -6,6 +6,7 @@
 
   # build-system
   poetry-core,
+  pythonRelaxDepsHook,
 
   # dependencies
   docstring-to-markdown,
@@ -35,8 +36,11 @@ buildPythonPackage rec {
 
   build-system = [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
+  pythonRelaxDeps = [ "jedi" ];
+
   dependencies = [
     docstring-to-markdown
     jedi
