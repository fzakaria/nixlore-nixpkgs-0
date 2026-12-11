From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ucspi-tcp: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:23:50 +0000
Message-ID: <600699.patch.ecc6e63ac012@nixpkgs.nixlore.dev>
In-Reply-To: <600699@nixpkgs.nixlore.dev>
References: <600699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600699/commits/ecc6e63ac012d29c6d7b96d3d1dca57f9b78012a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucspi-tcp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/uc/ucspi-tcp/package.nix b/pkgs/by-name/uc/ucspi-tcp/package.nix
index ddc6afdbe072..32b5bf1c467d 100644
--- a/pkgs/by-name/uc/ucspi-tcp/package.nix
+++ b/pkgs/by-name/uc/ucspi-tcp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchzip,
+  bashNonInteractive,
   quilt,
 }:
 
@@ -27,10 +28,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0x8h46wkm62dvyj1acsffcl4s06k5zh6139qxib3zzhk716hv5xg";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     quilt
   ];
 
+  # Shebangs of the sample clients (date@, http@, tcpcat and others)
+  buildInputs = [ bashNonInteractive ];
+
   # Plain upstream tarball doesn't build, apply patches from Debian
   postPatch = ''
     QUILT_PATCHES=$debian/patches quilt push -a
