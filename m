From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.skrl: fix warp-nn 0.4.0 compat
Date: Mon, 12 Oct 2026 15:11:27 +0000
Message-ID: <573244.patch.54b2e1a4e4b3@nixpkgs.nixlore.dev>
In-Reply-To: <573244@nixpkgs.nixlore.dev>
References: <573244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573244/commits/54b2e1a4e4b3051a3765cfd366b1102080a94995
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skrl/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/skrl/default.nix b/pkgs/development/python-modules/skrl/default.nix
index 35de6f8cd12a..3d3e846480c7 100644
--- a/pkgs/development/python-modules/skrl/default.nix
+++ b/pkgs/development/python-modules/skrl/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -44,6 +45,20 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-pntQ/7kefi7LLLG1DTKY9Zjlzb0UXiduQCzlX5PkZds=";
   };
 
+  patches = [
+    # Fix compatibility with warp-nn 0.4.0 (`training` became a read-only property)
+    # https://github.com/Toni-SM/skrl/pull/462
+    (fetchpatch {
+      name = "fix-warp-implementation-bugs.patch";
+      url = "https://github.com/Toni-SM/skrl/commit/2ec6ee1620b51b997bbf5273899223c6d9626d58.patch";
+      includes = [
+        "pyproject.toml"
+        "skrl/*"
+      ];
+      hash = "sha256-LzCrz7rSwyx62WlIzgDO0tKrzb3Dc1UpRCyf1NQh9g4=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
