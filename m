From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chromium: use vendored version of `libxslt` because of CVE-2026-125350
Date: Tue, 10 Nov 2026 20:09:03 +0000
Message-ID: <586355.patch.3e0c4e1e49b9@nixpkgs.nixlore.dev>
In-Reply-To: <586355@nixpkgs.nixlore.dev>
References: <586355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586355/commits/3e0c4e1e49b996de2e0f2dea34c980bd06416e9a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromium-review.googlesource.com/c/chromium/src/+/8762073

(cherry picked from commit 27bbdf453d73770f3739cd1e4951bdf9bc66546f)
---
 .../networking/browsers/chromium/common.nix   | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 62f69cc2417b..e86f53a59451 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -158,6 +158,14 @@ let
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
@@ -171,8 +179,12 @@ let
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
 
@@ -478,8 +490,12 @@ let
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
@@ -533,8 +549,12 @@ let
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
