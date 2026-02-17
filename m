From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chickenPackages_4.eggDerivation: move env variables into env
Date: Tue, 17 Feb 2026 12:54:48 +0000
Message-ID: <491384.patch.d24a440a4103@nixpkgs.nixlore.dev>
In-Reply-To: <491384@nixpkgs.nixlore.dev>
References: <491384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491384/commits/d24a440a410371e03ecaa3e69fa029fca3a8fd9c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/4/eggDerivation.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/chicken/4/eggDerivation.nix b/pkgs/development/compilers/chicken/4/eggDerivation.nix
index 7e334782fe78..a4eb19b8a927 100644
--- a/pkgs/development/compilers/chicken/4/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/4/eggDerivation.nix
@@ -26,10 +26,13 @@ stdenv.mkDerivation (
     nativeBuildInputs = [ makeWrapper ];
     buildInputs = [ chicken ];
 
-    CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
+    env = {
+      CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
 
-    CHICKEN_REPOSITORY = libPath;
-    CHICKEN_INSTALL_PREFIX = "$out";
+      CHICKEN_REPOSITORY = libPath;
+      CHICKEN_INSTALL_PREFIX = "$out";
+    }
+    // (args.env or { });
 
     installPhase = ''
       runHook preInstall
