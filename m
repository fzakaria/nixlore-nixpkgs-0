From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkdeveloptool: fix build on darwin
Date: Sun, 19 Oct 2025 17:10:08 +0000
Message-ID: <453564.patch.36a6c1d35ca5@nixpkgs.nixlore.dev>
In-Reply-To: <453564@nixpkgs.nixlore.dev>
References: <453564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453564/commits/36a6c1d35ca52799db829dec24973cddb47aed82
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkdeveloptool/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rk/rkdeveloptool/package.nix b/pkgs/by-name/rk/rkdeveloptool/package.nix
index 9b319231ad05..4b9047484665 100644
--- a/pkgs/by-name/rk/rkdeveloptool/package.nix
+++ b/pkgs/by-name/rk/rkdeveloptool/package.nix
@@ -26,7 +26,9 @@ stdenv.mkDerivation {
   buildInputs = [ libusb1 ];
 
   # main.cpp:1568:36: error: '%s' directive output may be truncated writing up to 557 bytes into a region of size 5
-  CPPFLAGS = lib.optionals stdenv.cc.isGNU [ "-Wno-error=format-truncation" ];
+  CPPFLAGS =
+    lib.optionals stdenv.cc.isGNU [ "-Wno-error=format-truncation" ]
+    ++ lib.optionals stdenv.isDarwin [ "-Wno-error=vla-cxx-extension" ];
 
   meta = with lib; {
     homepage = "https://github.com/rockchip-linux/rkdeveloptool";
