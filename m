From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.ray{lib,gui}: fix with patch 3.0.0
Date: Mon, 04 Aug 2025 05:32:25 +0000
Message-ID: <430828.patch.b434ad691992@nixpkgs.nixlore.dev>
In-Reply-To: <430828@nixpkgs.nixlore.dev>
References: <430828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430828/commits/b434ad6919928dcd03db3e5f6a5801f1db0888f6
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/raylib/default.nix | 13 +++++++++++++
 pkgs/development/ocaml-modules/raylib/raygui.nix  |  2 ++
 2 files changed, 15 insertions(+)

diff --git a/pkgs/development/ocaml-modules/raylib/default.nix b/pkgs/development/ocaml-modules/raylib/default.nix
index e6fbe711e7da..17708d871d2c 100644
--- a/pkgs/development/ocaml-modules/raylib/default.nix
+++ b/pkgs/development/ocaml-modules/raylib/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchurl,
+  fetchpatch,
   buildDunePackage,
   dune-configurator,
   ctypes,
@@ -23,6 +24,18 @@ buildDunePackage rec {
     hash = "sha256-/SeKgQOrhsAgMNk6ODAZlopL0mL0lVfCTx1ugmV1P/s=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-build-with-patch-3.0.0.patch";
+      url = "https://github.com/tjammer/raylib-ocaml/commit/40e6fef44e3c39d4526806c4b830da77c4fe4bb8.patch";
+      excludes = [
+        "dune-project"
+        "raygui.opam"
+      ];
+      hash = "sha256-MEZkkBgjL2iT6Av/s0tJCrW7+oyp9QD6sUbXEusCAWI=";
+    })
+  ];
+
   buildInputs = [
     dune-configurator
     patch
diff --git a/pkgs/development/ocaml-modules/raylib/raygui.nix b/pkgs/development/ocaml-modules/raylib/raygui.nix
index f4971b1b1e37..8f10576eae89 100644
--- a/pkgs/development/ocaml-modules/raylib/raygui.nix
+++ b/pkgs/development/ocaml-modules/raylib/raygui.nix
@@ -13,6 +13,8 @@ buildDunePackage rec {
     hash = "sha256-PQcVTAQKeTPkOOHk5w3O3Tz0n7jLvkIo3Urvrk66eMs=";
   };
 
+  inherit (raylib) patches;
+
   propagatedBuildInputs = [
     raylib
   ];
