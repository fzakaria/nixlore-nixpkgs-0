From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskwarrior3: 3.5.0 -> 3.6.0
Date: Thu, 26 Nov 2026 08:52:20 +0000
Message-ID: <593500.patch.824eafb03856@nixpkgs.nixlore.dev>
In-Reply-To: <593500@nixpkgs.nixlore.dev>
References: <593500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593500/commits/824eafb038561ad6cbf46e2b306385ee50faf0d4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GothenburgBitFactory/taskwarrior/compare/v3.5.0...v3.6.0

Changelog: https://github.com/GothenburgBitFactory/taskwarrior/releases/tag/v3.6.0
---
 pkgs/by-name/ta/taskwarrior3/package.nix | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index b3636472e240..8b517f55d71e 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -28,33 +28,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "taskwarrior";
-  version = "3.5.0";
+  version = "3.6.0";
   src = fetchFromGitHub {
     owner = "GothenburgBitFactory";
     repo = "taskwarrior";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ckVYO7Z5nF2xvPU4K/dktx/ht4gKTASlzZNkDjXXKyg=";
+    hash = "sha256-X2h87zC0LK+qxqF8jcXix2o5qRTNkL6HnXyc6Gy9JxE=";
     fetchSubmodules = true;
   };
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-vNi/gVzIzTXuuPkWNimDwPJG7COWJATzGaT6J4UrrTk=";
+    hash = "sha256-wPiXV0V6Yyoqm9oveDFd9qS3tdtxQiPOjRaC+sCPbeI=";
   };
-  patches = [
-    # Propagate system SQLite through the CMake/Rust bridge.
-    # https://github.com/GothenburgBitFactory/taskwarrior/pull/4223
-    (fetchpatch {
-      url = "https://github.com/GothenburgBitFactory/taskwarrior/commit/bd86de7a6e99b1bc8d1a8f5704a08571afd2cdef.patch";
-      hash = "sha256-6IAQlY5bExL9oCswIfs9D3MrcZKtQcSoNrEnAL46VXA=";
-    })
-
-    # Installs properly Bash scripts, just like fish. See:
-    # https://github.com/GothenburgBitFactory/taskwarrior/pull/4173
-    (fetchpatch {
-      url = "https://github.com/GothenburgBitFactory/taskwarrior/commit/c1958786deb9be8b245b4fc4c3efd0258cd70782.patch";
-      hash = "sha256-i/9m/ipF+yc2iMNoNWH4i2myUOilyKNqP2A5zWkCJaQ=";
-    })
-  ];
 
   # The CMakeLists files used by upstream issue a `cargo install` command to
   # install a rust tool (cxxbridge-cmd) that is supposed to be included in the Cargo.toml's and
