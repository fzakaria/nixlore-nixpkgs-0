From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] syncstorage-rs: link up firefox-syncserver test
Date: Thu, 27 Nov 2025 01:45:25 +0000
Message-ID: <465458.patch.eddabc6099e0@nixpkgs.nixlore.dev>
In-Reply-To: <465458@nixpkgs.nixlore.dev>
References: <465458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465458/commits/eddabc6099e032605402eb2149cad116c827badc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67af782e1158171c4fa00dd280a8a396bf240afd)
---
 pkgs/by-name/sy/syncstorage-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
index 8d91b26ae515..43e6eaa62bf2 100644
--- a/pkgs/by-name/sy/syncstorage-rs/package.nix
+++ b/pkgs/by-name/sy/syncstorage-rs/package.nix
@@ -8,6 +8,7 @@
   makeBinaryWrapper,
   lib,
   nix-update-script,
+  nixosTests,
 }:
 
 let
@@ -54,6 +55,8 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
+  passthru.tests = { inherit (nixosTests) firefox-syncserver; };
+
   meta = {
     description = "Mozilla Sync Storage built with Rust";
     homepage = "https://github.com/mozilla-services/syncstorage-rs";
