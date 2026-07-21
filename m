From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbde: fuse -> fuse3
Date: Tue, 21 Jul 2026 13:31:23 +0000
Message-ID: <544222.patch.fdc3625055b5@nixpkgs.nixlore.dev>
In-Reply-To: <544222@nixpkgs.nixlore.dev>
References: <544222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544222/commits/fdc3625055b54b969124aba296a66a6d3ef97883
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbde/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libbde/package.nix b/pkgs/by-name/li/libbde/package.nix
index acbdb3e1aa30..337e276d271c 100644
--- a/pkgs/by-name/li/libbde/package.nix
+++ b/pkgs/by-name/li/libbde/package.nix
@@ -2,7 +2,9 @@
   lib,
   stdenv,
   fetchurl,
-  fuse,
+  fuse3,
+  macfuse-stubs,
+  pkg-config,
   ncurses,
   python3,
   nix-update-script,
@@ -17,10 +19,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-La6rzBOfyBIXDn78vXb8GUt8jgQkzsqM38kRZ7t3Fp0=";
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
-    fuse
     ncurses
     python3
+    (if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse3)
   ];
 
   preInstall = ''
