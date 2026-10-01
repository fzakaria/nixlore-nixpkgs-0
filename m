From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] signal-desktop: fix missing endian headers in Darwin NASM build
Date: Thu, 01 Oct 2026 16:40:35 +0000
Message-ID: <569086.patch.c324372b6264@nixpkgs.nixlore.dev>
In-Reply-To: <569086@nixpkgs.nixlore.dev>
References: <569086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569086/commits/c324372b62641a6de3036fca9192899b3929806e
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6 Astra
---
 pkgs/by-name/si/signal-desktop/webrtc.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
index f1ee17439df6..5c8d719a9190 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -125,6 +125,15 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "libpulse.so.0" "${pulseaudio}/lib/libpulse.so.0"
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # NASM's bundled macOS config enables endian APIs unavailable in our SDK.
+    # Use machine/endian.h and NASM's own byte-order conversion functions.
+    for feature in HAVE_ENDIAN_H HAVE_SYS_ENDIAN_H \
+      HAVE_HTOBE16 HAVE_HTOBE32 HAVE_HTOBE64 \
+      HAVE_HTOLE16 HAVE_HTOLE32 HAVE_HTOLE64; do
+      substituteInPlace third_party/nasm/config/config-mac.h \
+        --replace-fail "#define $feature 1" "/* #undef $feature */"
+    done
+
     # Fix Darwin Python script shebangs for sandbox builds
     patchShebangs build/mac/should_use_hermetic_xcode.py build/toolchain/apple/linker_driver.py
 
