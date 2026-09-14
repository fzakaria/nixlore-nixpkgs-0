From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-semver-checks: fix build
Date: Mon, 14 Sep 2026 08:46:38 +0000
Message-ID: <563137.patch.66bd94b2df91@nixpkgs.nixlore.dev>
In-Reply-To: <563137@nixpkgs.nixlore.dev>
References: <563137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563137/commits/66bd94b2df914ee7b5640c3271d66d6e90f2ef5c
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-semver-checks/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-semver-checks/package.nix b/pkgs/by-name/ca/cargo-semver-checks/package.nix
index a4cf210527ef..e438bbd7c912 100644
--- a/pkgs/by-name/ca/cargo-semver-checks/package.nix
+++ b/pkgs/by-name/ca/cargo-semver-checks/package.nix
@@ -7,6 +7,7 @@
   testers,
   cargo-semver-checks,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,6 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cmake
   ];
 
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   buildInputs = [
     zlib
   ];
