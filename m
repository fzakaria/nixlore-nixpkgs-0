From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickwit: disable LTO, fix license
Date: Fri, 16 Oct 2026 14:21:35 +0000
Message-ID: <574858.patch.41e1f644f2a5@nixpkgs.nixlore.dev>
In-Reply-To: <574858@nixpkgs.nixlore.dev>
References: <574858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574858/commits/41e1f644f2a5e1f2a1139b51d41d0c3f68b6ef1b
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickwit/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quickwit/package.nix b/pkgs/by-name/qu/quickwit/package.nix
index a1c064c882b1..20f4183759cf 100644
--- a/pkgs/by-name/qu/quickwit/package.nix
+++ b/pkgs/by-name/qu/quickwit/package.nix
@@ -83,7 +83,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env = {
     RUSTFLAGS = "--cfg tokio_unstable";
 
-    CARGO_PROFILE_RELEASE_LTO = "fat";
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
 
     # needed for internal protobuf c wrapper library
@@ -101,7 +100,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Sub-second search & analytics engine on cloud storage";
     homepage = "https://quickwit.io/";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
     platforms = lib.platforms.all;
     mainProgram = "quickwit";
