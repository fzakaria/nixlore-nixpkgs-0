From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.scipp: use global pybind11_3_0 derivation
Date: Sat, 24 Oct 2026 16:52:22 +0000
Message-ID: <578385.patch.ae7677fea265@nixpkgs.nixlore.dev>
In-Reply-To: <578385@nixpkgs.nixlore.dev>
References: <578385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578385/commits/ae7677fea265029a5b4aa64c544bed649850cf36
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipp/default.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
index c39bf6acb7d2..0073b9145092 100644
--- a/pkgs/development/python-modules/scipp/default.nix
+++ b/pkgs/development/python-modules/scipp/default.nix
@@ -20,7 +20,7 @@
   boost,
   eigen,
   gtest,
-  pybind11,
+  pybind11_3_0,
   onetbb,
 
   # tests
@@ -36,15 +36,6 @@
   hypothesis,
 }:
 
-let
-  # https://github.com/scipp/scipp/blob/26.9.0/pyproject.toml#L7-L10
-  pybind11' = pybind11.overridePythonAttrs (old: {
-    version = "3.0.4";
-    src = old.src.override {
-      hash = "sha256-QZKnIOopEDsiRFkc1qQ+DaDHoTNuEEgQVeiAL0sQqak=";
-    };
-  });
-in
 buildPythonPackage (finalAttrs: {
   pname = "scipp";
   version = "26.9.0";
@@ -82,7 +73,8 @@ buildPythonPackage (finalAttrs: {
     boost
     eigen
     gtest
-    pybind11'
+    # https://github.com/scipp/scipp/blob/v26.9.0/pyproject.toml#L7-L10
+    pybind11_3_0
     units-llnl.passthru.top-level
     onetbb
   ];
