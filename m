From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-xref: Fix compatibility with elm 0.19.2
Date: Sun, 27 Sep 2026 08:17:39 +0000
Message-ID: <567372.patch.f3f105dcd197@nixpkgs.nixlore.dev>
In-Reply-To: <567372@nixpkgs.nixlore.dev>
References: <567372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567372/commits/f3f105dcd19764cbc497144e0d7991fc13615d8a
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply patch to fix build with updated elm compiler
---
 .../compilers/elm/packages/elm-xref/default.nix      | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-xref/default.nix b/pkgs/development/compilers/elm/packages/elm-xref/default.nix
index 697d9f5caaff..cd9b1a5bffee 100644
--- a/pkgs/development/compilers/elm/packages/elm-xref/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-xref/default.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   elmPackages,
+  fetchpatch,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -16,7 +17,16 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-J58NTSMo2uxpWFnPX+AGHVAqQOiRfgBxYzis/PZp1MA=";
   };
 
-  npmDepsHash = "sha256-LZynUf2M+g31mia41jw7vmGNugUUUAX/TehDxQ7j+YY=";
+  patches = [
+    # Upstream PR:
+    # https://github.com/zwilias/elm-xref/pull/17
+    (fetchpatch {
+      url = "https://github.com/turboMaCk/elm-xref/commit/55ad630c1afc110197a4785bd2a4cd2388a1d160.patch";
+      hash = "sha256-67s8gozhkWN8ci/S3OSwnNABdATY7gpBPy7zaZJPamw=";
+    })
+  ];
+
+  npmDepsHash = "sha256-QH/F0vhva806AL5F3ySMAyfyrLLqCV32WMGTi715X5I=";
 
   nativeBuildInputs = [
     elmPackages.elm
