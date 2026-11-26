From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chirpstack-udp-forwarder: use finalAttrs
Date: Thu, 26 Nov 2026 15:57:26 +0000
Message-ID: <593702.patch.2784e3e43c8c@nixpkgs.nixlore.dev>
In-Reply-To: <593702@nixpkgs.nixlore.dev>
References: <593702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593702/commits/2784e3e43c8cc590c72b44e522e587aa7c3fced0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix b/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix
index 6ec28c33c64e..42cada6d4fdc 100644
--- a/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix
+++ b/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix
@@ -7,14 +7,14 @@
   versionCheckHook,
   protobuf,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chirpstack-udp-forwarder";
   version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "chirpstack";
     repo = "chirpstack-udp-forwarder";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-XPSAn+w4G8YErjKIG0a+F+ep+QBIwzL2BEffyccLLXw=";
   };
 
@@ -35,4 +35,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = [ lib.maintainers.stv0g ];
     mainProgram = "chirpstack-udp-forwarder";
   };
-}
+})
