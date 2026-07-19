From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mozart2: move top-level definitions to derivation
Date: Sun, 19 Jul 2026 15:29:32 +0000
Message-ID: <543526.patch.c831bccf07dd@nixpkgs.nixlore.dev>
In-Reply-To: <543526@nixpkgs.nixlore.dev>
References: <543526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543526/commits/c831bccf07ddd69811f610fefe24288712b0d0f9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mozart/default.nix | 6 ++++--
 pkgs/top-level/all-packages.nix               | 5 +----
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
index 1421301668a3..b3040351e35e 100644
--- a/pkgs/development/compilers/mozart/default.nix
+++ b/pkgs/development/compilers/mozart/default.nix
@@ -8,8 +8,8 @@
   boost183,
   llvmPackages,
   gmp,
-  emacs,
-  jre_headless,
+  emacs-nox,
+  jre8_headless,
   tcl,
   tk,
 }:
@@ -25,6 +25,8 @@ let
     url = "https://github.com/layus/mozart2/releases/download/v2.0.0-beta.1/bootcompiler.jar";
     sha256 = "1hgh1a8hgzgr6781as4c4rc52m2wbazdlw3646s57c719g5xphjz";
   };
+  emacs = emacs-nox;
+  jre_headless = jre8_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
 in
 stdenv.mkDerivation {
   inherit pname version;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee3452607a6a..9f789eac0467 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3992,10 +3992,7 @@ with pkgs;
 
   mono6 = callPackage ../development/compilers/mono/6.nix { };
 
-  mozart2 = callPackage ../development/compilers/mozart {
-    emacs = emacs-nox;
-    jre_headless = jre8_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
+  mozart2 = callPackage ../development/compilers/mozart { };
 
   mozart2-binary = callPackage ../development/compilers/mozart/binary.nix { };
 
