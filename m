From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crab-hole: fix tests with system jemalloc
Date: Mon, 09 Nov 2026 21:26:28 +0000
Message-ID: <585703.patch.633d47fa4216@nixpkgs.nixlore.dev>
In-Reply-To: <585703@nixpkgs.nixlore.dev>
References: <585703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585703/commits/633d47fa42163221d6a0e37e894cf683b703a871
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crab-hole/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cr/crab-hole/package.nix b/pkgs/by-name/cr/crab-hole/package.nix
index 9ccae42ac2ab..97cc02d0951a 100644
--- a/pkgs/by-name/cr/crab-hole/package.nix
+++ b/pkgs/by-name/cr/crab-hole/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-eAVsursZ19H9xyuiClQmGcqh343JP5eKfBkxXrXlM3I=";
 
+  checkInputs = [ rust-jemalloc-sys ];
+
   meta = {
     description = "Pi-Hole clone written in Rust using Hickory DNS";
     homepage = "https://github.com/LuckyTurtleDev/crab-hole";
