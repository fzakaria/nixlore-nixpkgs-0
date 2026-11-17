From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <dev@ntr.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-cyclonedx: fix build
Date: Tue, 17 Nov 2026 08:02:08 +0000
Message-ID: <589378.patch.e13e8bc66f97@nixpkgs.nixlore.dev>
In-Reply-To: <589378@nixpkgs.nixlore.dev>
References: <589378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589378/commits/e13e8bc66f97dca20552bc9f77966e4c527e0ac0
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the package hash changed after the bump made by r-ryantm.
This also reactivates the tests, as they have been fixed, see
https://github.com/CycloneDX/cyclonedx-rust-cargo/issues/807
---
 pkgs/by-name/ca/cargo-cyclonedx/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-cyclonedx/package.nix b/pkgs/by-name/ca/cargo-cyclonedx/package.nix
index 722b9827966c..bdb5e40fdf91 100644
--- a/pkgs/by-name/ca/cargo-cyclonedx/package.nix
+++ b/pkgs/by-name/ca/cargo-cyclonedx/package.nix
@@ -16,15 +16,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "CycloneDX";
     repo = "cyclonedx-rust-cargo";
     rev = "cargo-cyclonedx-${finalAttrs.version}";
-    hash = "sha256-yKXlFQESexmWrAkLJaNblMoKFpruFHTkNtB12pUCGj8=";
+    hash = "sha256-Ne+oufpXfI19KwRjnBAPeSM65ja+5O26+Yl8e+DUsjM=";
   };
 
   cargoHash = "sha256-aUfygtpGleCpuetyJHGHzs8J5VFkrk996ZqmTYgTwEk=";
 
-  # Test suite is broken since rustc 1.90, see:
-  # https://github.com/CycloneDX/cyclonedx-rust-cargo/issues/807
-  doCheck = false;
-
   nativeBuildInputs = [
     pkg-config
   ];
