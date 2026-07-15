From: "Tomasz Feliksik" <tomasz.feliksik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jedi-language-server: 0.46.0 -> 0.47.0
Date: Wed, 15 Jul 2026 01:01:43 +0000
Message-ID: <542018.patch.d4e6c3485e1a@nixpkgs.nixlore.dev>
In-Reply-To: <542018@nixpkgs.nixlore.dev>
References: <542018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542018/commits/d4e6c3485e1a7db1dbd23c68aea2490cc1de0e42
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.47.0 switched its build backend from poetry-core to hatchling; update
build-system to match. Upstream also relaxed the jedi bound to <0.21,
which nixpkgs' jedi 0.20.0 and pygls 2.1.1 satisfy.

Assisted-by: Claude Opus 4.8 (via Claude Code)
---
 .../python-modules/jedi-language-server/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
index ee63c0a81d29..67906be1a8f5 100644
--- a/pkgs/development/python-modules/jedi-language-server/default.nix
+++ b/pkgs/development/python-modules/jedi-language-server/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  hatchling,
 
   # dependencies
   docstring-to-markdown,
@@ -23,18 +23,18 @@
 
 buildPythonPackage rec {
   pname = "jedi-language-server";
-  version = "0.46.0";
+  version = "0.47.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pappasam";
     repo = "jedi-language-server";
     tag = "v${version}";
-    hash = "sha256-8B/FYktdWtZvB8Us6zQ3gvx1MxJTzP2xyj1VhnM+Viw=";
+    hash = "sha256-UXFIVj2g/s669vgS9uLH+5qFjNFoIFhS5S6XDbzRYwU=";
   };
 
   build-system = [
-    poetry-core
+    hatchling
   ];
 
   pythonRelaxDeps = [
