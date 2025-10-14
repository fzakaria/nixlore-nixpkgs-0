From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] visp: replace v4l-utils with libv4l
Date: Tue, 14 Oct 2025 17:56:34 +0000
Message-ID: <452012.patch.b3e713ac9e29@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012/commits/b3e713ac9e298dce64f9a87c5a38d518abf0f96c
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this project only depends on the v4l libraries, not the utilities
---
 pkgs/by-name/vi/visp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visp/package.nix b/pkgs/by-name/vi/visp/package.nix
index b17dffcc4caf..b1eb7773e690 100644
--- a/pkgs/by-name/vi/visp/package.nix
+++ b/pkgs/by-name/vi/visp/package.nix
@@ -23,7 +23,7 @@
   python3Packages,
   stdenv,
   texliveSmall,
-  v4l-utils,
+  libv4l,
   libpthread-stubs,
   zbar,
   zlib,
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     coin3d
-    v4l-utils
+    libv4l
   ];
 
   doCheck = true;
