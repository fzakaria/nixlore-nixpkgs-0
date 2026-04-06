From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alfis: add xdotool to buildInputs
Date: Mon, 06 Apr 2026 07:14:08 +0000
Message-ID: <507193.patch.fdd5d36b9954@nixpkgs.nixlore.dev>
In-Reply-To: <507193@nixpkgs.nixlore.dev>
References: <507193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507193/commits/fdd5d36b99549cae08c36db3a79680f8497050ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alfis/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alfis/package.nix b/pkgs/by-name/al/alfis/package.nix
index b0291211b5d6..ed3fcaa29445 100644
--- a/pkgs/by-name/al/alfis/package.nix
+++ b/pkgs/by-name/al/alfis/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   makeWrapper,
   webkitgtk_4_1,
+  xdotool,
   zenity,
   withGui ? true,
 }:
@@ -28,7 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = lib.optional (withGui && stdenv.hostPlatform.isLinux) webkitgtk_4_1;
+  buildInputs = lib.optionals (withGui && stdenv.hostPlatform.isLinux) [
+    webkitgtk_4_1
+    xdotool
+  ];
 
   buildNoDefaultFeatures = true;
   buildFeatures = [ "doh" ] ++ lib.optional withGui "webgui";
