From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] galene: run all tests in passthru
Date: Thu, 05 Nov 2026 18:11:06 +0000
Message-ID: <583711.patch.38f596e434fd@nixpkgs.nixlore.dev>
In-Reply-To: <583711@nixpkgs.nixlore.dev>
References: <583711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583711/commits/38f596e434fda2bb2a43ebafac5c3c7988613545
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd9a2d3a1fd60dee516db0e4bedce16903f19ec0)
---
 nixos/tests/all-tests.nix          | 2 +-
 pkgs/by-name/ga/galene/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c0b62c757ca..220cb854d00d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -644,7 +644,7 @@ in
   };
   fscrypt = runTest ./fscrypt.nix;
   ft2-clone = runTest ./ft2-clone.nix;
-  galene = discoverTests (import ./galene.nix { inherit runTest; });
+  galene = import ./galene.nix { inherit runTest; };
   gancio = runTest ./gancio.nix;
   garage_1 = import ./garage {
     inherit runTest;
diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index c4fcffc2c263..1dcc569fc87a 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -36,7 +36,7 @@ buildGoModule (finalAttrs: {
   '';
 
   passthru = {
-    tests.vm = nixosTests.galene.basic;
+    tests = nixosTests.galene;
     updateScript = nix-update-script {
       extraArgs = [ "--version-regex=galene-(.*)" ];
     };
