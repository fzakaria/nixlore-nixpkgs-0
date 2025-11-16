From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] iio-sensor-proxy: support libssc
Date: Sun, 16 Nov 2025 13:24:49 +0000
Message-ID: <462230.patch.18718f27e6f1@nixpkgs.nixlore.dev>
In-Reply-To: <462230@nixpkgs.nixlore.dev>
References: <462230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462230/commits/18718f27e6f1da9929b2c4a50029de899d0c193d
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-sensor-proxy/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ii/iio-sensor-proxy/package.nix b/pkgs/by-name/ii/iio-sensor-proxy/package.nix
index f7755333b773..723b8f065d1f 100644
--- a/pkgs/by-name/ii/iio-sensor-proxy/package.nix
+++ b/pkgs/by-name/ii/iio-sensor-proxy/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch2,
+  fetchpatch,
   glib,
   cmake,
   libxml2,
@@ -13,6 +13,8 @@
   systemd,
   polkit,
   udevCheckHook,
+  libssc,
+  libqmi,
 }:
 
 stdenv.mkDerivation rec {
@@ -33,10 +35,19 @@ stdenv.mkDerivation rec {
       --replace 'polkit_policy_directory' "'$out/share/polkit-1/actions'"
   '';
 
+  patches = [
+    # https://gitlab.freedesktop.org/hadess/iio-sensor-proxy/-/merge_requests/381
+    (fetchpatch {
+      url = "https://gitlab.postmarketos.org/postmarketOS/pmaports/-/raw/af17d8f3a7572ed2be40d5a28c6ce08c74bd36c7/temp/iio-sensor-proxy/0001-iio-sensor-proxy-depend-on-libssc.patch";
+      hash = "sha256-faOpfR6qit68R2b+sk9/k4XeA6Ao5UuerrfFzMaD3MM=";
+    })
+  ];
+
   buildInputs = [
     libgudev
     systemd
     polkit
+    libssc
   ];
 
   nativeBuildInputs = [
@@ -52,6 +63,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     (lib.mesonOption "udevrulesdir" "${placeholder "out"}/lib/udev/rules.d")
     (lib.mesonOption "systemdsystemunitdir" "${placeholder "out"}/lib/systemd/system")
+    (lib.mesonBool "ssc-support" true)
   ];
 
   doInstallCheck = true;
