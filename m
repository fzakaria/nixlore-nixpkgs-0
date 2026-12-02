From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pict-rs: unbreak on darwin
Date: Wed, 02 Dec 2026 04:03:25 +0000
Message-ID: <596411.patch.dc68b75172a3@nixpkgs.nixlore.dev>
In-Reply-To: <596411@nixpkgs.nixlore.dev>
References: <596411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596411/commits/dc68b75172a3fbc56162cc5052e966b20965131a
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/pi/pict-rs/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pi/pict-rs/package.nix b/pkgs/by-name/pi/pict-rs/package.nix
index 9a2bdf2e2d18..826c9e4f309d 100644
--- a/pkgs/by-name/pi/pict-rs/package.nix
+++ b/pkgs/by-name/pi/pict-rs/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   fetchFromGitea,
   rustPlatform,
@@ -47,7 +46,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.tests = { inherit (nixosTests) pict-rs; };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Simple image hosting service";
     mainProgram = "pict-rs";
     homepage = "https://git.asonix.dog/asonix/pict-rs";
