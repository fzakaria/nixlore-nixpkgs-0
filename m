From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <dev@ntr.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-cyclonedx: disable checks
Date: Tue, 18 Nov 2025 20:25:46 +0000
Message-ID: <462996.patch.aedbe86f1ed0@nixpkgs.nixlore.dev>
In-Reply-To: <462996@nixpkgs.nixlore.dev>
References: <462996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462996/commits/aedbe86f1ed01797b0cc1e2e85a215b202cbe31b
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite is broken since rustc 1.90, see:
https://github.com/CycloneDX/cyclonedx-rust-cargo/issues/807
---
 pkgs/by-name/ca/cargo-cyclonedx/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-cyclonedx/package.nix b/pkgs/by-name/ca/cargo-cyclonedx/package.nix
index d33e3b8bb700..34f8ff041331 100644
--- a/pkgs/by-name/ca/cargo-cyclonedx/package.nix
+++ b/pkgs/by-name/ca/cargo-cyclonedx/package.nix
@@ -21,6 +21,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-deczbMPeJsnmXbVB60stKhJJZRIIwjY5vExS3x3b6aU=";
 
+  # Test suite is broken since rustc 1.90, see:
+  # https://github.com/CycloneDX/cyclonedx-rust-cargo/issues/807
+  doCheck = false;
+
   nativeBuildInputs = [
     pkg-config
   ];
