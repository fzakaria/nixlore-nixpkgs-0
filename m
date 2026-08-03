From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphonePackages.liblinphone: fix build
Date: Mon, 03 Aug 2026 11:39:01 +0000
Message-ID: <548789.patch.84f5040a2852@nixpkgs.nixlore.dev>
In-Reply-To: <548789@nixpkgs.nixlore.dev>
References: <548789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548789/commits/84f5040a2852558d56ae756496c6c47ba8819ce9
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply patch from the AUR: https://aur.archlinux.org/cgit/aur.git/tree/zxing.patch?h=liblinphone&id=bb2e36d42d73226fa4fe1aaa543d864fd9cbf09a
---
 .../linphone/liblinphone/default.nix          |  4 +++
 .../linphone/liblinphone/zxing.patch          | 27 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/linphone/liblinphone/zxing.patch

diff --git a/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix
index 41c7c5239a35..151a56cee30c 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix
@@ -17,6 +17,10 @@
 mkLinphoneDerivation {
   pname = "liblinphone";
 
+  patches = [
+    ./zxing.patch
+  ];
+
   cmakeFlags = [
     "-DENABLE_UNIT_TESTS=NO" # Do not build test executables
     "-DENABLE_STRICT=NO" # Do not build with -Werror
diff --git a/pkgs/applications/networking/instant-messengers/linphone/liblinphone/zxing.patch b/pkgs/applications/networking/instant-messengers/linphone/liblinphone/zxing.patch
new file mode 100644
index 000000000000..bcf310cc3660
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/linphone/liblinphone/zxing.patch
@@ -0,0 +1,27 @@
+diff -urN liblinphone-5.4.119/src/factory/factory.cpp liblinphone-5.4.119-bak/src/factory/factory.cpp
+--- liblinphone-5.4.119/src/factory/factory.cpp
++++ liblinphone-5.4.119-bak/src/factory/factory.cpp
+@@ -28,14 +28,12 @@
+ #include <BitMatrixIO.h>
+ #include <CharacterSet.h>
+ #include <MultiFormatWriter.h>
+-#include <TextUtfEncoding.h>
+ #else
+ #include <ZXing/BarcodeFormat.h>
+ #include <ZXing/BitMatrix.h>
+ #include <ZXing/BitMatrixIO.h>
+ #include <ZXing/CharacterSet.h>
+ #include <ZXing/MultiFormatWriter.h>
+-#include <ZXing/TextUtfEncoding.h>
+ #endif
+ #ifdef JPEG_ENABLED
+ #include <mediastreamer2/msvideo.h>
+@@ -926,7 +924,7 @@
+ 	}
+
+ 	auto writer = ZXing::MultiFormatWriter(format).setMargin((int)margin).setEncoding(encoding).setEccLevel(eccLevel);
+-	auto matrix = writer.encode(ZXing::TextUtfEncoding::FromUtf8(code), (int)width, (int)height);
++	auto matrix = writer.encode(code, (int)width, (int)height);
+ 	auto bitmap = ZXing::ToMatrix<uint8_t>(matrix);
+
+ 	LinphoneContent *content = Factory::createContent();
