From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] qtmultimedia: fix D3D11 header case for MinGW
Date: Thu, 08 Jan 2026 16:07:02 +0000
Message-ID: <478115.patch.61b4c141faf2@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/61b4c141faf21d58f3d12cafcbc8d16e261dae14
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use d3d11.h casing (case-sensitive hosts)
---
 .../libraries/qt-6/modules/qtmultimedia/default.nix  |  1 +
 .../windows-lowercase-d3d11-headers.patch            | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-lowercase-d3d11-headers.patch

diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index 16c9f4d501a6..f5ce36a252c2 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -65,6 +65,7 @@ qtModule {
   patches = lib.optionals stdenv.hostPlatform.isMinGW [
     ./windows-no-uppercase-libs.patch
     ./windows-resolve-function-name.patch
+    ./windows-lowercase-d3d11-headers.patch
   ];
 
   cmakeFlags = [
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-lowercase-d3d11-headers.patch b/pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-lowercase-d3d11-headers.patch
new file mode 100644
index 000000000000..9b5cb06ad7ba
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-lowercase-d3d11-headers.patch
@@ -0,0 +1,12 @@
+--- a/src/plugins/multimedia/ffmpeg/ffmpeg_pch.h
++++ b/src/plugins/multimedia/ffmpeg/ffmpeg_pch.h
+@@ -21,7 +21,7 @@
+ 
+ #ifdef Q_OS_WINDOWS
+ #  include <qt_windows.h>
+-#  include <D3d11.h>
++#  include <d3d11.h>
+ #  include <dxgi1_2.h>
+ #  include <mfapi.h>
+ #  include <mfidl.h>
+
