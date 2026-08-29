From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.xclip: fix build
Date: Sat, 29 Aug 2026 18:00:20 +0000
Message-ID: <557759.patch.32641a078ffb@nixpkgs.nixlore.dev>
In-Reply-To: <557759@nixpkgs.nixlore.dev>
References: <557759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557759/commits/32641a078ffb368d726227363b0cbc933212d2fc
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xclip/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xclip/package.nix b/pkgs/by-name/xc/xclip/package.nix
index 058e28e314b6..f4a029bdb750 100644
--- a/pkgs/by-name/xc/xclip/package.nix
+++ b/pkgs/by-name/xc/xclip/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  pkg-config,
   libxmu,
 }:
 
@@ -17,10 +18,18 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0q0hmvcjlv8arhh1pzhja2wglyj6n7z209jnpnzd281kqqv4czcs";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
 
   buildInputs = [ libxmu ];
 
+  # Make AC_CHECK_LIB(Xmu, XmuClientWindow) work.
+  preConfigure = lib.optionalString stdenv.hostPlatform.isStatic ''
+    configureFlagsArray+=("LIBS=$("$PKG_CONFIG" --libs xmu)")
+  '';
+
   meta = {
     description = "Tool to access the X clipboard from a console application";
     homepage = "https://github.com/astrand/xclip";
