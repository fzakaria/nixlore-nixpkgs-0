From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.firedrake-fiat: skip bulk update and add updateScript
Date: Mon, 01 Sep 2025 22:51:43 +0000
Message-ID: <439362.patch.0b06031ede56@nixpkgs.nixlore.dev>
In-Reply-To: <439362@nixpkgs.nixlore.dev>
References: <439362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439362/commits/0b06031ede562c2d92a17b11729c199620187140
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/firedrake-fiat/default.nix       | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/firedrake-fiat/default.nix b/pkgs/development/python-modules/firedrake-fiat/default.nix
index 9c3d2aa279bd..25a5b3466f24 100644
--- a/pkgs/development/python-modules/firedrake-fiat/default.nix
+++ b/pkgs/development/python-modules/firedrake-fiat/default.nix
@@ -11,6 +11,7 @@
   symengine,
   fenics-ufl,
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -62,6 +63,18 @@ buildPythonPackage rec {
     "--skip-download"
   ];
 
+  passthru = {
+    # python updater script sets the wrong tag
+    skipBulkUpdate = true;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "([0-9.]+)"
+      ];
+    };
+  };
+
   meta = {
     description = "FInite element Automatic Tabulator";
     homepage = "http://fenics-fiat.readthedocs.org/";
