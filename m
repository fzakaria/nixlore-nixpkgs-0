From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ruff, ty: add passthru.test for run-nspawn
Date: Fri, 04 Dec 2026 12:26:25 +0000
Message-ID: <597478.patch.b9a0eb0dc49b@nixpkgs.nixlore.dev>
In-Reply-To: <597478@nixpkgs.nixlore.dev>
References: <597478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597478/commits/b9a0eb0dc49bd89736b90e10f543a02d60edfaa8
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also mention run-virtiofsd-qemu

(cherry picked from commit 70324dae4380ef3766e5b3f82db5bfde8e194a94)
---
 pkgs/by-name/ru/ruff/package.nix | 3 +++
 pkgs/by-name/ty/ty/package.nix   | 4 +++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index 069b5c7c62fa..7f3cd9d43877 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -87,7 +87,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      # ensure that an update doesn't break run-virtiofsd-qemu or the test-driver.
       nixos-test-driver-busybox = nixosTests.nixos-test-driver.busybox;
+      # ensure that an update doesn't break run-nspawn.
+      nixos-test-simple-container = nixosTests.simple-container;
     };
     # Updating `ruff` needs to be done on staging due to NixOS tests. Disabling r-ryantm update bot:
     # nixpkgs-update: no auto update
diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 5f8ff401fd63..2b7d4e6a2493 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -106,9 +106,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
 
-    # ensure that an update doesn't break the test-driver.
     tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      # ensure that an update doesn't break run-virtiofsd-qemu or the test-driver.
       nixos-test-driver-busybox = nixosTests.nixos-test-driver.busybox;
+      # ensure that an update doesn't break run-nspawn.
+      nixos-test-simple-container = nixosTests.simple-container;
     };
   };
 
