From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] incus: switch fetchpatch2 to fetchpatch
Date: Mon, 19 Oct 2026 13:58:33 +0000
Message-ID: <576006.patch.96bf2b848d4c@nixpkgs.nixlore.dev>
In-Reply-To: <576006@nixpkgs.nixlore.dev>
References: <576006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576006/commits/96bf2b848d4c41b68620e8eee60af915228bc0bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Talked to some people earlier this year and fetchpatch still seems to
be the preffered version.
Since we currently don't have patches it's an opportunity to switch.

(cherry picked from commit 05a6d941b7fefff940d967fdffeb06bcf88f1bc8)
---
 pkgs/by-name/in/incus/client.nix  | 4 ++--
 pkgs/by-name/in/incus/generic.nix | 4 ++--
 pkgs/by-name/in/incus/lts.nix     | 1 -
 pkgs/by-name/in/incus/package.nix | 1 -
 4 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/in/incus/client.nix b/pkgs/by-name/in/incus/client.nix
index beaec29e15c8..46d95a0a6bbc 100644
--- a/pkgs/by-name/in/incus/client.nix
+++ b/pkgs/by-name/in/incus/client.nix
@@ -9,11 +9,11 @@
   lib,
   buildGoModule,
   installShellFiles,
-  fetchpatch2,
+  fetchpatch,
 }:
 let
   pname = "incus${lib.optionalString lts "-lts"}-client";
-  evaluatedPatches = if lib.isFunction patches then patches fetchpatch2 else patches;
+  evaluatedPatches = if lib.isFunction patches then patches fetchpatch else patches;
 in
 
 buildGoModule {
diff --git a/pkgs/by-name/in/incus/generic.nix b/pkgs/by-name/in/incus/generic.nix
index 827280a10bab..ed4e81edcfd3 100644
--- a/pkgs/by-name/in/incus/generic.nix
+++ b/pkgs/by-name/in/incus/generic.nix
@@ -14,7 +14,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch2,
+  fetchpatch,
   acl,
   buildPackages,
   cowsql,
@@ -52,7 +52,7 @@ let
       sphinxext-opengraph
     ]
   );
-  evaluatedPatches = if lib.isFunction patches then patches fetchpatch2 else patches;
+  evaluatedPatches = if lib.isFunction patches then patches fetchpatch else patches;
 in
 
 buildGoModule (finalAttrs: {
diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index b08c4b720844..9f592350416e 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -2,7 +2,6 @@ import ./generic.nix {
   hash = "sha256-LYQ7PFYLjXGqztovhvfJ9XR7xpinPvMvKZgiqsAUvbc=";
   version = "7.0.2";
   vendorHash = "sha256-huplVEZrpV5jI2nXJcmtFeY5SPDBSYwoZ1EtvEUY5Q0=";
-  patches = fetchpatch2: [ ];
   lts = true;
   nixUpdateExtraArgs = [
     "--version-regex=^v(7\\.0\\.[0-9]+)$"
diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index a6ca1f8765ec..a27d61a7b0e4 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -2,7 +2,6 @@ import ./generic.nix {
   hash = "sha256-Kqz1fF/0jvqOtYqYSPI37M5vmqNrpfdZx2isbLcJTJg=";
   version = "7.5.1";
   vendorHash = "sha256-erg2ull2Dvw4lXIcjDyS/HVObqYUIh7k4GUsTJ61giY=";
-  patches = fetchpatch2: [ ];
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
   ];
