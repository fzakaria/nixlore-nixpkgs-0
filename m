From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rhvoice: fix build
Date: Sat, 16 May 2026 12:29:30 +0000
Message-ID: <520886.patch.bec223333be5@nixpkgs.nixlore.dev>
In-Reply-To: <520886@nixpkgs.nixlore.dev>
References: <520886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520886/commits/bec223333be5c3360c0006395b2dc1381bfac97e
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhvoice/cstdint.patch | 25 +++++++++++++++++++++++++
 pkgs/by-name/rh/rhvoice/package.nix   |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/rh/rhvoice/cstdint.patch

diff --git a/pkgs/by-name/rh/rhvoice/cstdint.patch b/pkgs/by-name/rh/rhvoice/cstdint.patch
new file mode 100644
index 000000000000..af62b8326051
--- /dev/null
+++ b/pkgs/by-name/rh/rhvoice/cstdint.patch
@@ -0,0 +1,25 @@
+diff --git a/src/audio/file_playback_stream_impl.hpp b/src/audio/file_playback_stream_impl.hpp
+index 952fc6a..a411934 100644
+--- a/src/audio/file_playback_stream_impl.hpp
++++ b/src/audio/file_playback_stream_impl.hpp
+@@ -18,6 +18,7 @@
+ 
+ #include <string>
+ #include <fstream>
++#include <cstdint>
+ #include "playback_stream_impl.hpp"
+ 
+ namespace RHVoice
+diff --git a/src/audio/playback_stream_impl.hpp b/src/audio/playback_stream_impl.hpp
+index 37c4de3..2506e7f 100644
+--- a/src/audio/playback_stream_impl.hpp
++++ b/src/audio/playback_stream_impl.hpp
+@@ -18,6 +18,8 @@
+ 
+ #include "audio.hpp"
+ 
++#include <cstdint>
++
+ namespace RHVoice
+ {
+   namespace audio
diff --git a/pkgs/by-name/rh/rhvoice/package.nix b/pkgs/by-name/rh/rhvoice/package.nix
index ae54561acdce..c6bb2e5cc370 100644
--- a/pkgs/by-name/rh/rhvoice/package.nix
+++ b/pkgs/by-name/rh/rhvoice/package.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     #     - PKG_CONFIG_PATH, to find available (sound) libraries
     #     - RPATH, to link to the newly built libraries
     ./honor_nix_environment.patch
+    ./cstdint.patch
   ];
 
   nativeBuildInputs = [
