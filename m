From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ortie: fix build with system aws-lc and libgit2
Date: Wed, 11 Nov 2026 18:11:42 +0000
Message-ID: <586834.patch.acddbbf171ed@nixpkgs.nixlore.dev>
In-Reply-To: <586834@nixpkgs.nixlore.dev>
References: <586834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586834/commits/acddbbf171ed4efff4aa50582c0df2f3acd2ee17
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/ortie/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/or/ortie/package.nix b/pkgs/by-name/or/ortie/package.nix
index cd14514263ba..e79cfaded075 100644
--- a/pkgs/by-name/or/ortie/package.nix
+++ b/pkgs/by-name/or/ortie/package.nix
@@ -1,4 +1,5 @@
 {
+  aws-lc,
   buildFeatures ? [ ],
   buildNoDefaultFeatures ? false,
   buildPackages,
@@ -8,6 +9,7 @@
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   installShellFiles,
   lib,
+  libgit2,
   openssl,
   pkg-config,
   rustPlatform,
@@ -63,10 +65,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
-  buildInputs =
-    lib.optional nativeTls openssl
-    # dbus is provided by vendors on windows
-    ++ lib.optional (notify && !stdenv.hostPlatform.isWindows) dbus';
+  buildInputs = [
+    aws-lc
+    libgit2
+  ]
+  ++ lib.optional nativeTls openssl
+  # dbus is provided by vendors on windows
+  ++ lib.optional (notify && !stdenv.hostPlatform.isWindows) dbus';
 
   buildFeatures =
     buildFeatures
