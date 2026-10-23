From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pure-eval: 0.2.3 -> 0.2.4
Date: Fri, 23 Oct 2026 22:15:30 +0000
Message-ID: <578073.patch.f6e3f610e5d0@nixpkgs.nixlore.dev>
In-Reply-To: <578073@nixpkgs.nixlore.dev>
References: <578073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578073/commits/f6e3f610e5d0fc3cb402153f2cf6f08cd4e73811
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alexmojaki/pure_eval/compare/v0.2.3...v0.2.4
---
 pkgs/development/python-modules/pure-eval/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pure-eval/default.nix b/pkgs/development/python-modules/pure-eval/default.nix
index 659223779ba7..ae2b9b0fe88e 100644
--- a/pkgs/development/python-modules/pure-eval/default.nix
+++ b/pkgs/development/python-modules/pure-eval/default.nix
@@ -6,17 +6,16 @@
   toml,
   pytestCheckHook,
 }:
-
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pure-eval";
-  version = "0.2.3";
+  version = "0.2.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "alexmojaki";
     repo = "pure_eval";
-    rev = "v${version}";
-    hash = "sha256-gdP8/MkzTyjkZaWUG5PoaOtBqzbCXYNYBX2XBLWLh18=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-F2IalcLbIXBSTd0YE7jIJFwXr5ViPQd16FyzrPLD04o=";
   };
 
   build-system = [ setuptools-scm ];
@@ -33,4 +32,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
