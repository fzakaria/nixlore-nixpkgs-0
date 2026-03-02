From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.conan:_0.0.6_=E2=86=92_0.0.7?=
Date: Mon, 02 Mar 2026 20:24:28 +0000
Message-ID: <495941.patch.a38dad75a928@nixpkgs.nixlore.dev>
In-Reply-To: <495941@nixpkgs.nixlore.dev>
References: <495941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495941/commits/a38dad75a92884a27500bda476103fe8faf5fe0e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/conan/default.nix | 11 +++++------
 pkgs/development/ocaml-modules/conan/lwt.nix     |  4 ++--
 pkgs/development/ocaml-modules/conan/unix.nix    |  8 ++------
 3 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/ocaml-modules/conan/default.nix b/pkgs/development/ocaml-modules/conan/default.nix
index 17f6b11b875a..f9a1d16b6d2e 100644
--- a/pkgs/development/ocaml-modules/conan/default.nix
+++ b/pkgs/development/ocaml-modules/conan/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchurl,
   buildDunePackage,
-  version ? "0.0.6",
   ptime,
   re,
   uutf,
@@ -12,13 +11,13 @@
   rresult,
 }:
 
-buildDunePackage {
+buildDunePackage (finalAttrs: {
   pname = "conan";
-  inherit version;
+  version = "0.0.7";
 
   src = fetchurl {
-    url = "https://github.com/mirage/conan/releases/download/v${version}/conan-${version}.tbz";
-    hash = "sha256-shAle4gXFf+53L+IZ4yFWewq7yZ5WlMEr9WotLvxHhY=";
+    url = "https://github.com/mirage/conan/releases/download/v${finalAttrs.version}/conan-${finalAttrs.version}.tbz";
+    hash = "sha256-4ZbyGLnPRImRQ8vO71i+jlEWYB/FJCSelY7uBuH4dBU=";
   };
 
   propagatedBuildInputs = [
@@ -44,4 +43,4 @@ buildDunePackage {
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/conan/lwt.nix b/pkgs/development/ocaml-modules/conan/lwt.nix
index d93c9393d367..1f3f0dae8dbb 100644
--- a/pkgs/development/ocaml-modules/conan/lwt.nix
+++ b/pkgs/development/ocaml-modules/conan/lwt.nix
@@ -2,7 +2,7 @@
   buildDunePackage,
   conan,
   lwt,
-  bigstringaf,
+  bstr,
   alcotest,
   crowbar,
   fmt,
@@ -16,7 +16,7 @@ buildDunePackage {
   propagatedBuildInputs = [
     conan
     lwt
-    bigstringaf
+    bstr
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/conan/unix.nix b/pkgs/development/ocaml-modules/conan/unix.nix
index 5a5825bc69bf..3f9ae29a69c4 100644
--- a/pkgs/development/ocaml-modules/conan/unix.nix
+++ b/pkgs/development/ocaml-modules/conan/unix.nix
@@ -1,7 +1,7 @@
 {
   buildDunePackage,
-  fetchpatch,
   conan,
+  cachet,
   alcotest,
   crowbar,
   fmt,
@@ -12,12 +12,8 @@ buildDunePackage {
   pname = "conan-unix";
   inherit (conan) version src meta;
 
-  patches = fetchpatch {
-    url = "https://github.com/mirage/conan/commit/16872a71be3ef2870d32df849e7abcbaec4fe95d.patch";
-    hash = "sha256-/j9nNGOklzNrdIPW7SMNhKln9EMXiXmvPmNRpXc/l/Y=";
-  };
-
   propagatedBuildInputs = [
+    cachet
     conan
   ];
 
