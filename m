From: "Shota Arakaki" <syotaa1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: resolve cross-compilation issue for dune and opaline
Date: Wed, 24 Dec 2025 17:18:00 +0000
Message-ID: <473890.patch.d5e1eeece2f0@nixpkgs.nixlore.dev>
In-Reply-To: <473890@nixpkgs.nixlore.dev>
References: <473890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473890/commits/d5e1eeece2f057face74a69859847ee75a357fa9
X-GitHub-Login: ecofighter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Inherit ocamlPackages in dune package definition
- Add opaline package with proper ocamlPackages inheritance
---
 pkgs/top-level/all-packages.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb6250777a91..30ed650a7ca0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1865,9 +1865,12 @@ with pkgs;
 
   dune_2 = callPackage ../by-name/du/dune/package.nix {
     version = "2.9.3";
+    inherit ocamlPackages;
   };
 
-  dune_3 = callPackage ../by-name/du/dune/package.nix { };
+  dune_3 = callPackage ../by-name/du/dune/package.nix {
+    inherit ocamlPackages;
+  };
 
   dvc = with python3.pkgs; toPythonApplication dvc;
 
@@ -2069,6 +2072,8 @@ with pkgs;
 
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
+  opaline = callPackage ../by-name/op/opaline/package.nix { inherit ocamlPackages; };
+
   inherit (ocamlPackages) patdiff;
 
   patool = with python3Packages; toPythonApplication patool;
