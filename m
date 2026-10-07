From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt-cacher-ng: fix build on gcc 16
Date: Wed, 07 Oct 2026 21:58:25 +0000
Message-ID: <571517.patch.5cf32d0db353@nixpkgs.nixlore.dev>
In-Reply-To: <571517@nixpkgs.nixlore.dev>
References: <571517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571517/commits/5cf32d0db353f40f602c1bbc91aea3dabbfd7446
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt-cacher-ng/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ap/apt-cacher-ng/package.nix b/pkgs/by-name/ap/apt-cacher-ng/package.nix
index 95a1bdf69359..4724136ea8dd 100644
--- a/pkgs/by-name/ap/apt-cacher-ng/package.nix
+++ b/pkgs/by-name/ap/apt-cacher-ng/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LkiH1ocDljNJkqzNMx4Sy6ht/vhXUy9hC7BjWo4ykA0=";
   };
 
+  postPatch = ''
+    sed -i '1i #include <cstdint>' src/aclogger.h src/ahttpurl.h
+  '';
+
   nativeBuildInputs = [
     cmake
     doxygen
