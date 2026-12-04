From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.coal: add python3Packages.eigenpy.withCholmod support
Date: Fri, 04 Dec 2026 16:37:27 +0000
Message-ID: <597560.patch.c02aa1b87e31@nixpkgs.nixlore.dev>
In-Reply-To: <597560@nixpkgs.nixlore.dev>
References: <597560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597560/commits/c02aa1b87e318ecc78b214f4c7300083953730af
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/development/python-modules/coal/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/coal/default.nix b/pkgs/development/python-modules/coal/default.nix
index 28a7e1642d4f..f70494132519 100644
--- a/pkgs/development/python-modules/coal/default.nix
+++ b/pkgs/development/python-modules/coal/default.nix
@@ -10,6 +10,7 @@
   eigenpy,
   pylatexenc,
   numpy,
+  suitesparse,
 
   buildStandalone ? true,
 }:
@@ -35,6 +36,8 @@ toPythonModule (
     ++ super.propagatedBuildInputs
     ++ lib.optional buildStandalone coal;
 
+    buildInputs = super.buildInputs ++ lib.optional eigenpy.withCholmod suitesparse;
+
     nativeCheckInputs = [
       pythonImportsCheckHook
     ];
