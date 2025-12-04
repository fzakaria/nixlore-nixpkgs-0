From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: fix build against Qt 6.10
Date: Thu, 04 Dec 2025 02:38:38 +0000
Message-ID: <467699.patch.f178d989fba3@nixpkgs.nixlore.dev>
In-Reply-To: <467699@nixpkgs.nixlore.dev>
References: <467699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467699/commits/f178d989fba386a0dc4edb8bb5e5fe1c2720ab9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb6814595205894791920d8b08a3af5477c04c44)
---
 pkgs/by-name/sd/sdrangel/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index 562220f0386a..203ac01b72c9 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -12,6 +12,7 @@
   dsdcc,
   faad2,
   fetchFromGitHub,
+  fetchpatch,
   fftwFloat,
   flac,
   glew,
@@ -51,6 +52,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VYSM9ldzx/8tWKQb++qGROSXdeEXIDhGqnnHUmkW4+k=";
   };
 
+  patches = [
+    # Fix build with Qt 6.10, remove when the commit reaches a release
+    (fetchpatch {
+      url = "https://github.com/f4exb/sdrangel/commit/fd6a8d51f8c39fd31b4e864f528bf1921ebd4260.patch";
+      hash = "sha256-S8LQbCTEgyEt1wByDsDMqqyQjK5HALtvUIODgQ1skSA=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
