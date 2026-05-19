From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lomiri.qtmir: Add Lomiri VM tests to passthru.tests
Date: Tue, 19 May 2026 07:45:24 +0000
Message-ID: <521850.patch.e59ae16417d0@nixpkgs.nixlore.dev>
In-Reply-To: <521850@nixpkgs.nixlore.dev>
References: <521850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521850/commits/e59ae16417d05f65c1c571af627a51f00766cada
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If passthru.tests were being run for reverse deps by default, this wouldn't be necessary. But they aren't. So make the connection between qtmir and Lomiri more explicit.
---
 pkgs/desktops/lomiri/development/qtmir/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/lomiri/development/qtmir/default.nix b/pkgs/desktops/lomiri/development/qtmir/default.nix
index 6760cbbd9555..4e816971ad54 100644
--- a/pkgs/desktops/lomiri/development/qtmir/default.nix
+++ b/pkgs/desktops/lomiri/development/qtmir/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
+  nixosTests,
   testers,
   cmake,
   cmake-extras,
@@ -125,7 +126,9 @@ stdenv.mkDerivation (finalAttrs: {
   # Tests currently unavailable when building with Mir2
   doCheck = false;
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests = nixosTests.lomiri // {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
 
   meta = {
     description = "QPA plugin to make Qt a Mir server";
