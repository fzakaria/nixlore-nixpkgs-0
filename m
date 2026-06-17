From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.sqlite-vec: fix version in pyproject.toml
Date: Wed, 17 Jun 2026 20:52:38 +0000
Message-ID: <532778.patch.5f2bcd2a01e3@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/5f2bcd2a01e3d0580eba02bacbdb4eedd8863219
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlite-vec/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sqlite-vec/default.nix b/pkgs/development/python-modules/sqlite-vec/default.nix
index fa5786b24425..2f710628c9b6 100644
--- a/pkgs/development/python-modules/sqlite-vec/default.nix
+++ b/pkgs/development/python-modules/sqlite-vec/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchpatch,
+  pyprojectVersionPatchHook,
 
   # build-system
   setuptools,
@@ -58,6 +59,10 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   dependencies = [
     sqlite-vec-c
   ];
