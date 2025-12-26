From: "Shota Arakaki" <syotaa1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] fix: resolve cross-compilation issue for dune and opaline
Date: Fri, 26 Dec 2025 18:41:46 +0000
Message-ID: <474396.patch.b314561b96bd@nixpkgs.nixlore.dev>
In-Reply-To: <474396@nixpkgs.nixlore.dev>
References: <474396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474396/commits/b314561b96bddf4080705502ea7622147ef7f5ea
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Inherit ocamlPackages in dune package definition
- Add opaline package with proper ocamlPackages inheritance
---
 pkgs/top-level/all-packages.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c81b8be72489..e466110a526c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1860,9 +1860,12 @@ with pkgs;
 
   dune_2 = callPackage ../by-name/du/dune/package.nix {
     version = "2.9.3";
+    inherit ocamlPackages;
   };
 
-  dune_3 = callPackage ../by-name/du/dune/package.nix { };
+  dune_3 = callPackage ../by-name/du/dune/package.nix {
+    inherit ocamlPackages;
+  };
 
   dvc = with python3.pkgs; toPythonApplication dvc;
 
@@ -2064,6 +2067,8 @@ with pkgs;
 
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
+  opaline = callPackage ../by-name/op/opaline/package.nix { inherit ocamlPackages; };
+
   inherit (ocamlPackages) patdiff;
 
   patool = with python3Packages; toPythonApplication patool;
