From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] genemichaels: switch to fetchCrate
Date: Sun, 26 Oct 2025 17:37:54 +0000
Message-ID: <455944.patch.e7572dfb7471@nixpkgs.nixlore.dev>
In-Reply-To: <455944@nixpkgs.nixlore.dev>
References: <455944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455944/commits/e7572dfb7471d157e265340260e289a618f5aaa2
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way we can avoid tests failing due to unstable libraries in the
workspace (they'll be replaced by stable versions from Crates)
---
 pkgs/by-name/ge/genemichaels/package.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ge/genemichaels/package.nix b/pkgs/by-name/ge/genemichaels/package.nix
index 0dbbe783edab..63b1d44e0846 100644
--- a/pkgs/by-name/ge/genemichaels/package.nix
+++ b/pkgs/by-name/ge/genemichaels/package.nix
@@ -1,28 +1,19 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitHub,
+  fetchCrate,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "genemichaels";
   version = "0.5.13";
 
-  src = fetchFromGitHub {
-    owner = "andrewbaxter";
-    repo = "genemichaels";
-    rev = "genemichaels-v${version}";
-    hash = "sha256-pzGTKswETm7RR0up1eSWC+X633rsVmEAJ3DYM8z6paQ=";
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-ZJr5cN+Bam71fPDwhcYUVop5JW8145tzY7Sk75fjhvQ=";
   };
 
-  cargoHash = "sha256-J7uibeoIKLC3jo5TstzC8udK+miAA52321eapOHVzbM=";
-
-  cargoBuildFlags = [ "--package ${pname}" ];
-  # cargoTestFlags is not used because genemichaels is tightly coupled to the
-  # other crates in the workspace and by not setting it, we run all the tests.
-  # If a dependency crate is failing its tests, we want to know about it. For
-  # example, between versions 0.5.8 and 0.5.12, there was a failing test in one
-  # of the other workspace members that genemichaels depends on.
+  cargoHash = "sha256-SVJ3vXa2yNhdayUsYNpXSqLrMzi4JzjKuh0VTteIOLs=";
 
   meta = {
     description = "Even formats macros";
