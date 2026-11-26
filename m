From: "reedrw" <mrnitsuj1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shticker-book-unwritten: 1.20 -> 1.3.1
Date: Thu, 26 Nov 2026 21:03:20 +0000
Message-ID: <593844.patch.24f2201aa4d3@nixpkgs.nixlore.dev>
In-Reply-To: <593844@nixpkgs.nixlore.dev>
References: <593844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593844/commits/24f2201aa4d34ec257cc0735c82428cabc74d384
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sh/shticker-book-unwritten/package.nix      |  4 +++-
 .../sh/shticker-book-unwritten/unwrapped.nix    | 17 +++++++++++++----
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shticker-book-unwritten/package.nix b/pkgs/by-name/sh/shticker-book-unwritten/package.nix
index 658926290fae..946b0aeedbde 100644
--- a/pkgs/by-name/sh/shticker-book-unwritten/package.nix
+++ b/pkgs/by-name/sh/shticker-book-unwritten/package.nix
@@ -2,10 +2,12 @@
   buildFHSEnv,
   callPackage,
   lib,
+
+  withSecretStore ? false,
 }:
 let
 
-  shticker-book-unwritten-unwrapped = callPackage ./unwrapped.nix { };
+  shticker-book-unwritten-unwrapped = callPackage ./unwrapped.nix { inherit withSecretStore; };
 
 in
 buildFHSEnv {
diff --git a/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix b/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix
index 2378fd45bb11..fe7673c8c8c9 100644
--- a/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix
+++ b/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix
@@ -1,23 +1,32 @@
 {
   rustPlatform,
   fetchCrate,
+  aws-lc,
   pkg-config,
   openssl,
+  lib,
+
+  withSecretStore ? false,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shticker-book-unwritten";
-  version = "1.2.0";
+  version = "1.3.1";
 
   src = fetchCrate {
     inherit (finalAttrs) version;
     crateName = "shticker_book_unwritten";
-    hash = "sha256-jI2uL8tMUmjZ5jPkCV2jb98qtKwi9Ti4NVCPfuO3iB4=";
+    hash = "sha256-omQfnKJQomB2Am5m0yIGaEdu8MaDcUmlq+2OOBEi4bw=";
   };
 
-  cargoHash = "sha256-0eumZoAL8/nkeFS+sReCAYKHiXiqZHfdC/9Ao5U6/SQ=";
+  cargoHash = "sha256-fWp+8wiqqmJoM2mTu7AYqOa9dOS0gidXiKIs2Z63jK4=";
+
+  buildFeatures = lib.optionals withSecretStore [ "secret-store" ];
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+  ];
 })
