From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.nutpie: fix build
Date: Thu, 12 Nov 2026 15:09:26 +0000
Message-ID: <587229.patch.02f1da7c42f9@nixpkgs.nixlore.dev>
In-Reply-To: <587229@nixpkgs.nixlore.dev>
References: <587229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587229/commits/02f1da7c42f94645cf978e8414a84829aa3f4e98
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nutpie/default.nix | 14 ++++++++++++++
 pkgs/top-level/python-packages.nix                 |  2 +-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nutpie/default.nix b/pkgs/development/python-modules/nutpie/default.nix
index 3e6327d3a45a..dc0941b7e21a 100644
--- a/pkgs/development/python-modules/nutpie/default.nix
+++ b/pkgs/development/python-modules/nutpie/default.nix
@@ -9,6 +9,12 @@
   cargo,
   rustc,
 
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  zstd,
+
   # dependencies
   arro3-core,
   arviz,
@@ -58,6 +64,14 @@ buildPythonPackage (finalAttrs: {
     rustc
   ];
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
   dependencies = [
     arro3-core
     arviz
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b357da42c088..560df0c086c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12448,7 +12448,7 @@ self: super: with self; {
 
   nutils-poly = callPackage ../development/python-modules/nutils-poly { };
 
-  nutpie = callPackage ../development/python-modules/nutpie { };
+  nutpie = callPackage ../development/python-modules/nutpie { inherit (pkgs) zstd; };
 
   nvchecker = callPackage ../development/python-modules/nvchecker { };
 
