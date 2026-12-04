From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: 2.6.9 -> 2.6.11
Date: Fri, 04 Dec 2026 15:06:19 +0000
Message-ID: <597534.patch.58db6ea4c877@nixpkgs.nixlore.dev>
In-Reply-To: <597534@nixpkgs.nixlore.dev>
References: <597534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597534/commits/58db6ea4c8774c5c99920342cb9df23e54c9eee4
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix |  4 ++--
 pkgs/top-level/all-packages.nix             | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index b38d56a691dd..d3e851daac43 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -30,8 +30,8 @@ let
     "2.4.6".sha256 = "sha256-pImQeELa4JoXJtYphb96VmcKrqLz7KH7cCO8pnw/MJE=";
     # By unofficial and very loose convention we keep the latest version of
     # SBCL, and the previous one in case someone quickly needs to roll back.
-    "2.6.8".sha256 = "sha256-rVEm39+6XbJ+53vMJYkwIP5SLQt2U9RbTEeVrePdwj0=";
     "2.6.9".sha256 = "sha256-xv0dc1Vw60/zTK+WCZiMp37QvRK1XQmk/tB1vokNpRM=";
+    "2.6.11".sha256 = "sha256-GYAJ/VhKpF5KWA0/c5V9UPVJxOnZj1GwhwnUB+u+Y08=";
   };
   # Collection of pre-built SBCL binaries for platforms that need them for
   # bootstrapping. Ideally these are to be avoided.  If ECL (or any other
@@ -247,7 +247,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--prefix=$out"
     "--xc-host=${lib.escapeShellArg bootstrapLisp'}"
   ]
-  ++ map (x: "--with-${x}") finalAttrs.enableFeatures
+  ++ map (x: "--with%-${x}") finalAttrs.enableFeatures
   ++ map (x: "--without-${x}") finalAttrs.disableFeatures
   ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin") [
     "--arch=arm64"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5f0b765b809..9c63c0612d4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6409,23 +6409,23 @@ with pkgs;
     ];
   };
 
-  sbcl_2_6_8 = wrapLisp {
-    pkg = callPackage ../development/compilers/sbcl { version = "2.6.8"; };
+  sbcl_2_6_9 = wrapLisp {
+    pkg = callPackage ../development/compilers/sbcl { version = "2.6.9"; };
     faslExt = "fasl";
     flags = [
       "--dynamic-space-size"
       "3000"
     ];
   };
-  sbcl_2_6_9 = wrapLisp {
-    pkg = callPackage ../development/compilers/sbcl { version = "2.6.9"; };
+  sbcl_2_6_11 = wrapLisp {
+    pkg = callPackage ../development/compilers/sbcl { version = "2.6.11"; };
     faslExt = "fasl";
     flags = [
       "--dynamic-space-size"
       "3000"
     ];
   };
-  sbcl = sbcl_2_6_9;
+  sbcl = sbcl_2_6_11;
 
   sbclPackages = recurseIntoAttrs sbcl.pkgs;
 
