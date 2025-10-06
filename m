From: "Justin Buchanan" <justbuchanan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualgl-lib: fix build against CMake >= 4.0
Date: Mon, 06 Oct 2025 19:30:00 +0000
Message-ID: <449229.patch.4e448b4d6b88@nixpkgs.nixlore.dev>
In-Reply-To: <449229@nixpkgs.nixlore.dev>
References: <449229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449229/commits/4e448b4d6b88f3b36b8e2c5e0e746405028cb19c
X-GitHub-Login: justbuchanan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #449216
---
 pkgs/tools/X11/virtualgl/lib.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/X11/virtualgl/lib.nix b/pkgs/tools/X11/virtualgl/lib.nix
index de9df296f208..65433208c155 100644
--- a/pkgs/tools/X11/virtualgl/lib.nix
+++ b/pkgs/tools/X11/virtualgl/lib.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DVGL_SYSTEMFLTK=1"
     "-DTJPEG_LIBRARY=${libjpeg_turbo.out}/lib/libturbojpeg.so"
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "4.0")
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
