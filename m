From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xclip: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:15:51 +0000
Message-ID: <598344.patch.03e904c3d5bf@nixpkgs.nixlore.dev>
In-Reply-To: <598344@nixpkgs.nixlore.dev>
References: <598344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598344/commits/03e904c3d5bf7e6a7ed72413bc097623dcc4fbcb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xclip/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xclip/package.nix b/pkgs/by-name/xc/xclip/package.nix
index f4a029bdb750..2c1a7b941c60 100644
--- a/pkgs/by-name/xc/xclip/package.nix
+++ b/pkgs/by-name/xc/xclip/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  bashNonInteractive,
   pkg-config,
   libxmu,
 }:
@@ -18,12 +19,19 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0q0hmvcjlv8arhh1pzhja2wglyj6n7z209jnpnzd281kqqv4czcs";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
 
-  buildInputs = [ libxmu ];
+  buildInputs = [
+    libxmu
+  ]
+  # Shebangs of xclip-copyfile, xclip-cutfile and xclip-pastefile
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
 
   # Make AC_CHECK_LIB(Xmu, XmuClientWindow) work.
   preConfigure = lib.optionalString stdenv.hostPlatform.isStatic ''
