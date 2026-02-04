From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] cargo-nextest: use finalAttrs
Date: Wed, 04 Feb 2026 14:40:36 +0000
Message-ID: <486938.patch.6d511b35b920@nixpkgs.nixlore.dev>
In-Reply-To: <486938@nixpkgs.nixlore.dev>
References: <486938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486938/commits/6d511b35b920229fec5cbbef897816641b7d6273
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-nextest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
index a2f0476fbf22..a3201f766a3c 100644
--- a/pkgs/by-name/ca/cargo-nextest/package.nix
+++ b/pkgs/by-name/ca/cargo-nextest/package.nix
@@ -6,14 +6,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-nextest";
   version = "0.9.124";
 
   src = fetchFromGitHub {
     owner = "nextest-rs";
     repo = "nextest";
-    tag = "cargo-nextest-${version}";
+    tag = "cargo-nextest-${finalAttrs.version}";
     hash = "sha256-qvJ/dqbls2fVSPY++kYBIeiu14eDD8ORuvcD8dEtMZ8=";
   };
 
@@ -51,4 +51,4 @@ rustPlatform.buildRustPackage rec {
       chrjabs
     ];
   };
-}
+})
