From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] gamenetworkingsockets: migrate to finalAttrs
Date: Sat, 24 Jan 2026 17:15:48 +0000
Message-ID: <483404.patch.4528e1aee8c1@nixpkgs.nixlore.dev>
In-Reply-To: <483404@nixpkgs.nixlore.dev>
References: <483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483404/commits/4528e1aee8c140a8010defc7eb2cacfe8f788451
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamenetworkingsockets/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ga/gamenetworkingsockets/package.nix b/pkgs/by-name/ga/gamenetworkingsockets/package.nix
index 21a4924ff3d8..bee7a9895761 100644
--- a/pkgs/by-name/ga/gamenetworkingsockets/package.nix
+++ b/pkgs/by-name/ga/gamenetworkingsockets/package.nix
@@ -11,14 +11,14 @@
 let
   protobuf = protobuf_21;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "GameNetworkingSockets";
   version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "ValveSoftware";
     repo = "GameNetworkingSockets";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "12741wmpvy7mcvqqmjg4a7ph75rwliwgclhk4imjijqf2qkvsphd";
   };
 
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     description = "GameNetworkingSockets is a basic transport layer for games";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     maintainers = [ lib.maintainers.sternenseemann ];
   };
-}
+})
