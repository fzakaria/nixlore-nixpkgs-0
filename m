From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/53] cxx-rs: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:20 +0000
Message-ID: <598188.patch.ffaf98d42605@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/ffaf98d42605ef876cda06dd8b22cc246cb2929d
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cx/cxx-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cx/cxx-rs/package.nix b/pkgs/by-name/cx/cxx-rs/package.nix
index ea9b3bdbe9f9..8f187bfe3a7b 100644
--- a/pkgs/by-name/cx/cxx-rs/package.nix
+++ b/pkgs/by-name/cx/cxx-rs/package.nix
@@ -4,6 +4,7 @@
   lib,
   rustPlatform,
   testers,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -55,6 +56,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     command = "cxxbridge --version";
   };
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Safe FFI between Rust and C++";
     mainProgram = "cxxbridge";
