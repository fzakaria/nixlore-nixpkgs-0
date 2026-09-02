From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/93] python3Packages.python-openevse-http: 1.0.1 -> 1.5.0
Date: Wed, 02 Sep 2026 20:40:02 +0000
Message-ID: <559280.patch.070b557835e3@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/070b557835e32796b1f0786f40cae319cc5f4aee
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/firstof9/python-openevse-http/compare/1.0.1...1.5.0

Changelog: https://github.com/firstof9/python-openevse-http/releases/tag/1.5.0
---
 .../python-modules/python-openevse-http/default.nix      | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-openevse-http/default.nix b/pkgs/development/python-modules/python-openevse-http/default.nix
index 962cb637c979..58be6d2b0996 100644
--- a/pkgs/development/python-modules/python-openevse-http/default.nix
+++ b/pkgs/development/python-modules/python-openevse-http/default.nix
@@ -14,16 +14,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-openevse-http";
-  version = "1.0.1";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firstof9";
     repo = "python-openevse-http";
     tag = finalAttrs.version;
-    hash = "sha256-X87nS/h+Lh//rf8pNrlX22HOpT3Bz/6QgWBfQEaDQP8=";
+    hash = "sha256-l4/ZeIi6em5Dmp7O15Wg4brd4J2kTsIxSqLSGFS/Ihs=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools-scm>=10.1.1" setuptools_scm
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
