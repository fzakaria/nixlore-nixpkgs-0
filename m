From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nwjs: switch to finalAttrs pattern
Date: Sun, 16 Nov 2025 14:36:15 +0000
Message-ID: <462257.patch.96de12981faf@nixpkgs.nixlore.dev>
In-Reply-To: <462257@nixpkgs.nixlore.dev>
References: <462257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462257/commits/96de12981faf82ca02699e1953f5affa33ce6f8e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index 838488ee21c7..e577bf516dfb 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -102,18 +102,17 @@ let
     ];
   };
 
-  version = "0.102.1";
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nwjs";
-  inherit version;
+  version = "0.102.1";
 
   src =
     let
       flavor = if sdk then "sdk-" else "";
     in
     fetchurl {
-      url = "https://dl.nwjs.io/v${version}/nwjs-${flavor}v${version}-linux-${bits}.tar.gz";
+      url = "https://dl.nwjs.io/v${finalAttrs.version}/nwjs-${flavor}v${finalAttrs.version}-linux-${bits}.tar.gz";
       # TODO: Write an update script to update all 4 hashes.
       # nixpkgs-update: no auto update
       hash =
@@ -176,4 +175,4 @@ stdenv.mkDerivation {
     mainProgram = "nw";
     license = lib.licenses.mit;
   };
-}
+})
