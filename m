From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris-unwrapped: 0.5.22 -> 0.5.23
Date: Thu, 26 Nov 2026 16:33:11 +0000
Message-ID: <593707.patch.4589f9d06cbd@nixpkgs.nixlore.dev>
In-Reply-To: <593707@nixpkgs.nixlore.dev>
References: <593707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593707/commits/4589f9d06cbda8bbf794ec15bd8c3914105856db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lutris/lutris/compare/v0.5.22...v0.5.23
(cherry picked from commit 3ea19a1b2bbafe4a9c520472fccca62709a850cc)
---
 pkgs/by-name/lu/lutris-unwrapped/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix
index 774a056c2bd0..07be3e770ddb 100644
--- a/pkgs/by-name/lu/lutris-unwrapped/package.nix
+++ b/pkgs/by-name/lu/lutris-unwrapped/package.nix
@@ -2,7 +2,6 @@
   python3Packages,
   lib,
   fetchFromGitHub,
-  fetchpatch,
 
   # build inputs
   atk,
@@ -64,23 +63,15 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lutris-unwrapped";
-  version = "0.5.22";
+  version = "0.5.23";
 
   src = fetchFromGitHub {
     owner = "lutris";
     repo = "lutris";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4mNknvfJQJEPZjQoNdKLQcW4CI93D6BUDPj8LtD940A=";
+    hash = "sha256-3kR7I9vG7bWbuqn5luomn3f6nuJIc+9z90NLXRFolRY=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-GnomeDesktop-AttributeError.patch";
-      url = "https://github.com/lutris/lutris/commit/fd91646fbae9b0f7ce90fb5d7dda34e8f13856fe.patch";
-      hash = "sha256-FCIEawp58JR9ImsFod2TMvWdXo2PmBi+4eoJz7rgcMo=";
-    })
-  ];
-
   pyproject = false;
 
   nativeBuildInputs = [
@@ -125,7 +116,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pypresence
     pyyaml
     requests
-    protobuf
     moddb
   ];
 
