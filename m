From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] abella: move all args out of top-level, refactor
Date: Sun, 28 Jun 2026 18:31:26 +0000
Message-ID: <536397.patch.d1293cadd932@nixpkgs.nixlore.dev>
In-Reply-To: <536397@nixpkgs.nixlore.dev>
References: <536397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536397/commits/d1293cadd93233df5723d586eb9bc26ca8bb36c1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/applications/science/logic/abella/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix                    | 4 +---
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/logic/abella/default.nix b/pkgs/applications/science/logic/abella/default.nix
index 210211a6b948..5902450717b6 100644
--- a/pkgs/applications/science/logic/abella/default.nix
+++ b/pkgs/applications/science/logic/abella/default.nix
@@ -13,10 +13,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "http://abella-prover.org/distributions/abella-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-80b/RUpE3KRY0Qu8eeTxAbk6mwGG6jVTPOP0qFjyj2M=";
+    hash = "sha256-80b/RUpE3KRY0Qu8eeTxAbk6mwGG6jVTPOP0qFjyj2M=";
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     rsync
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89e8ab34a9ae..e1804ddd67af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10513,9 +10513,7 @@ with pkgs;
 
   ### SCIENCE/LOGIC
 
-  abella = callPackage ../applications/science/logic/abella {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_12;
-  };
+  abella = callPackage ../applications/science/logic/abella { };
 
   inherit
     (callPackage ./rocq-packages.nix {
