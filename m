From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-packet-multiplexer: use finalAttrs
Date: Thu, 26 Nov 2026 15:54:28 +0000
Message-ID: <593701.patch.daf9fb61833e@nixpkgs.nixlore.dev>
In-Reply-To: <593701@nixpkgs.nixlore.dev>
References: <593701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593701/commits/daf9fb61833e1bc5f86aa8f694fdd4e11b251918
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix b/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
index a87e8f11759a..bdf20d11aa7c 100644
--- a/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
+++ b/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
@@ -5,14 +5,14 @@
   nix-update-script,
   versionCheckHook,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chirpstack-packet-multiplexer";
   version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "chirpstack";
     repo = "chirpstack-packet-multiplexer";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-GZygrejsenunkPlvejbi0MEIw226hrcbEYoBCRPQXMM=";
   };
 
@@ -31,4 +31,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = [ lib.maintainers.stv0g ];
     mainProgram = "chirpstack-packet-multiplexer";
   };
-}
+})
