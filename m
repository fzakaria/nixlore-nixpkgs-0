From: "Shota Arakaki" <syotaa1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: resolve cross-compilation issue for dune and opaline
Date: Fri, 26 Dec 2025 17:47:52 +0000
Message-ID: <474386.patch.ea6a2d4f9dd7@nixpkgs.nixlore.dev>
In-Reply-To: <474386@nixpkgs.nixlore.dev>
References: <474386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474386/commits/ea6a2d4f9dd7954784d482f28a240424b8c20f47
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Inherit ocamlPackages in dune package definition
- Add opaline package with proper ocamlPackages inheritance

(cherry picked from commit d5e1eeece2f057face74a69859847ee75a357fa9)
---
 pkgs/top-level/all-packages.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cb5f60ace1d..73c27ab1ca5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1903,9 +1903,12 @@ with pkgs;
 
   dune_2 = callPackage ../by-name/du/dune/package.nix {
     version = "2.9.3";
+    inherit ocamlPackages;
   };
 
-  dune_3 = callPackage ../by-name/du/dune/package.nix { };
+  dune_3 = callPackage ../by-name/du/dune/package.nix {
+    inherit ocamlPackages;
+  };
 
   dvc = with python3.pkgs; toPythonApplication dvc;
 
@@ -2175,6 +2178,8 @@ with pkgs;
 
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
+  opaline = callPackage ../by-name/op/opaline/package.nix { inherit ocamlPackages; };
+
   inherit (ocamlPackages) patdiff;
 
   patool = with python3Packages; toPythonApplication patool;
