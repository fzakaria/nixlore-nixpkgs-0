From: "Michal Atlas" <me+git@michal-atlas.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] abc-verifier: enable checks
Date: Fri, 08 May 2026 16:00:30 +0000
Message-ID: <518119.patch.3a73c481ace9@nixpkgs.nixlore.dev>
In-Reply-To: <518119@nixpkgs.nixlore.dev>
References: <518119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518119/commits/3a73c481ace9c4a4649998e4638d52fd879c0383
X-GitHub-Login: Michal-Atlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abc-verifier/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ab/abc-verifier/package.nix b/pkgs/by-name/ab/abc-verifier/package.nix
index c8aae0cd8a69..45ea406539aa 100644
--- a/pkgs/by-name/ab/abc-verifier/package.nix
+++ b/pkgs/by-name/ab/abc-verifier/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   readline,
+  gtest,
   cmake,
 }:
 
@@ -20,14 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ readline ];
 
+  doCheck = true;
+  checkInputs = [ gtest ];
+
   # thank you to the Arch Linux developers
   patches = [ ./cmake.patch ];
 
   cmakeFlags = [
-    # This prevents CMake from trying to download googletest during the build
-    (lib.cmakeBool "ABC_SKIP_TESTS" true)
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
-  ];
+  ]
+  # ABC CMake switches on definition not value
+  ++ lib.optional (!finalAttrs.doCheck) (lib.cmakeBool "ABC_SKIP_TESTS" true);
 
   installPhase = ''
     runHook preInstall
