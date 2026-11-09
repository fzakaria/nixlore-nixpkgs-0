From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fasm: fix updater by using native tools
Date: Mon, 09 Nov 2026 01:21:30 +0000
Message-ID: <585211.patch.724da90d44eb@nixpkgs.nixlore.dev>
In-Reply-To: <585211@nixpkgs.nixlore.dev>
References: <585211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585211/commits/724da90d44ebf7c582876088e3407bfcc2559fb4
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fasm/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix             | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/fasm/default.nix b/pkgs/development/compilers/fasm/default.nix
index 02776217b25a..0552d9bb21f6 100644
--- a/pkgs/development/compilers/fasm/default.nix
+++ b/pkgs/development/compilers/fasm/default.nix
@@ -3,6 +3,7 @@
   lib,
   fasm-bin,
   isx86_64,
+  updateScript ? fasm-bin.updateScript,
 }:
 
 stdenv.mkDerivation {
@@ -34,5 +35,5 @@ stdenv.mkDerivation {
     cp tools/readme.txt $docs/tools.txt
   '';
 
-  passthru.updateScript = fasm-bin.updateScript;
+  passthru = { inherit updateScript; };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 181b69d75e3d..da6130700b5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3014,7 +3014,10 @@ with pkgs;
 
   fasm = pkgsi686Linux.callPackage ../development/compilers/fasm {
     inherit (stdenv.hostPlatform) isx86_64;
+    # Run the updater with native tools rather than the 32-bit bootstrap tools.
+    inherit (fasm-bin) updateScript;
   };
+
   filecheck = with python3Packages; toPythonApplication filecheck;
 
   flutterPackages-bin = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
