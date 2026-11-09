From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chromium: use vendored version of `libxslt` because of CVE-2026-125350
Date: Mon, 09 Nov 2026 22:50:47 +0000
Message-ID: <585754.patch.27bbdf453d73@nixpkgs.nixlore.dev>
In-Reply-To: <585754@nixpkgs.nixlore.dev>
References: <585754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585754/commits/27bbdf453d73770f3739cd1e4951bdf9bc66546f
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromium-review.googlesource.com/c/chromium/src/+/8762073
---
 .../networking/browsers/chromium/common.nix   | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 01bd45904154..e03bcdbc1cea 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -157,6 +157,14 @@ let
     in
     attrs: lib.concatStringsSep " " (lib.attrValues (lib.mapAttrs toFlag attrs));
 
+  # Our libxslt is vulnerable to [CVE-2026-125350] (zero-day) and other CVEs the vendored
+  # version in chromium carries [patches] for. Exclude electron for now to spare us some
+  # rebuilds and because electon did not backport and release the fix for CVE-2026-125350 yet.
+  #
+  # [CVE-2026-125350]: https://chromium-review.googlesource.com/c/chromium/src/+/8762073
+  # [patches]: https://chromium.googlesource.com/chromium/src/+/refs/tags/157.0.8103.50/third_party/libxslt/chromium/
+  withSystemXslt = isElectron;
+
   # https://source.chromium.org/chromium/chromium/src/+/master:build/linux/unbundle/replace_gn_files.py
   gnSystemLibraries = [
     # TODO:
@@ -170,8 +178,12 @@ let
     # //third_party/libavif:libavif_enc(//build/toolchain/linux/unbundle:default)
     #   needs //third_party/libwebp:libwebp_sharpyuv(//build/toolchain/linux/unbundle:default)
     # "libwebp"
+  ]
+  ++ lib.optionals withSystemXslt [
     "libxml"
     "libxslt" # depends on libxml, always remove or re-add as a pair
+  ]
+  ++ [
     # "opus"
   ];
 
@@ -500,8 +512,12 @@ let
       libusb1
       re2
       ffmpeg
+    ]
+    ++ lib.optionals withSystemXslt [
       libxslt
       libxml2
+    ]
+    ++ [
       nasm
       nspr
       nss
@@ -557,8 +573,12 @@ let
       libusb1
       re2
       ffmpeg
+    ]
+    ++ lib.optionals withSystemXslt [
       libxslt
       libxml2
+    ]
+    ++ [
       nasm
       nspr
       nss
