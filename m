From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sane-frontends: fix build with gcc 15
Date: Fri, 02 Jan 2026 08:35:44 +0000
Message-ID: <476164.patch.4eb923beb62c@nixpkgs.nixlore.dev>
In-Reply-To: <476164@nixpkgs.nixlore.dev>
References: <476164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476164/commits/4eb923beb62c7975b99578972e8f732b1d756efe
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sane/frontends.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/sane/frontends.nix b/pkgs/applications/graphics/sane/frontends.nix
index 684b477187f8..21c34ad95c6c 100644
--- a/pkgs/applications/graphics/sane/frontends.nix
+++ b/pkgs/applications/graphics/sane/frontends.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch,
+  autoconf,
   sane-backends,
   libX11,
   gtk2,
@@ -67,10 +68,18 @@ stdenv.mkDerivation rec {
     gtk2
   ]
   ++ lib.optional (libusb-compat-0_1 != null) libusb-compat-0_1;
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+  ];
 
   enableParallelBuilding = true;
 
+  # https://bugzilla.redhat.com/show_bug.cgi?id=2341321
+  preConfigure = ''
+    autoconf
+  '';
+
   meta = {
     description = "Scanner Access Now Easy";
     homepage = "http://www.sane-project.org/";
