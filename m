From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angle-grinder: fix build with system jemalloc
Date: Tue, 10 Nov 2026 01:15:21 +0000
Message-ID: <585829.patch.e133fe02c434@nixpkgs.nixlore.dev>
In-Reply-To: <585829@nixpkgs.nixlore.dev>
References: <585829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585829/commits/e133fe02c4348d2f3fe19dec78a9379d6e665d33
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angle-grinder/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/an/angle-grinder/package.nix b/pkgs/by-name/an/angle-grinder/package.nix
index 09bd209626a7..a65c9d46ccd1 100644
--- a/pkgs/by-name/an/angle-grinder/package.nix
+++ b/pkgs/by-name/an/angle-grinder/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  rust-jemalloc-sys,
   nix-update-script,
 }:
 
@@ -18,6 +19,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-w1+wdvl4wmxOynsg7SmL5lSASd4Cl4OkMJoIBUmuKGY=";
 
+  buildInputs = [ rust-jemalloc-sys ];
+
   passthru = {
     updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   };
