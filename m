From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viser: allow rich 15
Date: Wed, 15 Jul 2026 09:33:39 +0000
Message-ID: <542169.patch.58849d22c4d1@nixpkgs.nixlore.dev>
In-Reply-To: <542169@nixpkgs.nixlore.dev>
References: <542169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542169/commits/58849d22c4d1dba16848f8320005d4b7e1daae13
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viser/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 0313910feef8..e30bdac6d16a 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
 
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -171,6 +170,11 @@ buildPythonPackage (finalAttrs: {
     "viser"
   ];
 
+  pythonRelaxDeps = [
+    # rich<15.0.0,>=13.3.3 not satisfied by version 15.0.0
+    "rich"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
