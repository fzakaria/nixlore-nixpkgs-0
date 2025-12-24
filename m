From: "pmenke" <info@pmenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrplay: fix missing udev rules
Date: Wed, 24 Dec 2025 02:28:33 +0000
Message-ID: <473743.patch.c6b4a5572c26@nixpkgs.nixlore.dev>
In-Reply-To: <473743@nixpkgs.nixlore.dev>
References: <473743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473743/commits/c6b4a5572c261bbb83e86d82fd2695c36c25ff05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udev rules were moved from `66-mirics.rules` into `install_lib.sh` in source.

fixes #472729

(cherry picked from commit 3e790fae7666a18986f26364b7ad6a3917691f0e)
---
 pkgs/by-name/sd/sdrplay/linux.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdrplay/linux.nix b/pkgs/by-name/sd/sdrplay/linux.nix
index 1f5393b5df5e..48fc7a86c692 100644
--- a/pkgs/by-name/sd/sdrplay/linux.nix
+++ b/pkgs/by-name/sd/sdrplay/linux.nix
@@ -43,12 +43,13 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
-    mkdir -p $out/{bin,lib,include}
+    mkdir -p $out/{bin,lib,include,lib/udev/rules.d}
     libName="libsdrplay_api"
     cp "${arch}/$libName.so.$majorMinorVersion" $out/lib/
     ln -s "$out/lib/$libName.so.$majorMinorVersion" "$out/lib/$libName.so.$majorVersion"
     ln -s "$out/lib/$libName.so.$majorVersion" "$out/lib/$libName.so"
     cp "${arch}/sdrplay_apiService" $out/bin/
     cp -r inc/* $out/include/
+    awk 'index($0, "cat > /etc/udev/rules.d/66-sdrplay.rules"){flag=1; next} /EOF/{flag=0} flag' install_lib.sh > $out/lib/udev/rules.d/66-sdrplay.rules
   '';
 }
