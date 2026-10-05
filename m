From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wiiuse: 0.15.6 -> 0.15.7
Date: Mon, 05 Oct 2026 13:48:08 +0000
Message-ID: <570520.patch.5c2446f303f4@nixpkgs.nixlore.dev>
In-Reply-To: <570520@nixpkgs.nixlore.dev>
References: <570520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570520/commits/5c2446f303f4211c040dfd150bdf9bb84c65c29e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiiuse/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/wi/wiiuse/package.nix b/pkgs/by-name/wi/wiiuse/package.nix
index 2d1e5b00a4c7..e0a3a95aaa08 100644
--- a/pkgs/by-name/wi/wiiuse/package.nix
+++ b/pkgs/by-name/wi/wiiuse/package.nix
@@ -2,20 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   bluez,
 }:
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "WiiUse";
-  version = "0.15.6";
+  version = "0.15.7";
 
   src = fetchFromGitHub {
     owner = "wiiuse";
     repo = "wiiuse";
     rev = finalAttrs.version;
-    sha256 = "sha256-l2CS//7rx5J3kI32yTSp0BDtP0T5+riLowtnxnfAotc=";
+    sha256 = "sha256-kB/iGzpO9lin3bTDlXBwZEdEg5UOivU1mnWDj/E44k4=";
   };
 
   outputs = [
@@ -25,16 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
     "lib"
   ];
 
-  patches = [
-    # Fix `.pc` files's double prefixes:
-    #   https://github.com/wiiuse/wiiuse/pull/153
-    (fetchpatch {
-      name = "pc-prefix.patch";
-      url = "https://github.com/wiiuse/wiiuse/commit/9c774ec0b71fa5119eabed823c35e4c745f3277c.patch";
-      hash = "sha256-WEHumCiNzsWfyMl7qu9xrlsNhgNcawdi+EFXf5w8jiE=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ bluez ];
