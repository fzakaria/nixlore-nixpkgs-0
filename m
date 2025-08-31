From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vbam: 2.1.11 -> 2.2.2
Date: Sun, 31 Aug 2025 04:53:22 +0000
Message-ID: <438801.patch.affbe08454ef@nixpkgs.nixlore.dev>
In-Reply-To: <438801@nixpkgs.nixlore.dev>
References: <438801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438801/commits/affbe08454efeef43d330711bdec0525f06d9c5e
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves #438570
---
 pkgs/by-name/vb/vbam/FindFFMPEG.cmake | 11 +++++++++++
 pkgs/by-name/vb/vbam/package.nix      |  8 ++++++--
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/vb/vbam/FindFFMPEG.cmake

diff --git a/pkgs/by-name/vb/vbam/FindFFMPEG.cmake b/pkgs/by-name/vb/vbam/FindFFMPEG.cmake
new file mode 100644
index 000000000000..d98172f15cfb
--- /dev/null
+++ b/pkgs/by-name/vb/vbam/FindFFMPEG.cmake
@@ -0,0 +1,11 @@
+find_package(PkgConfig REQUIRED)
+
+pkg_check_modules(FFMPEG REQUIRED IMPORTED_TARGET
+  libavcodec
+  libavformat
+  libavutil
+  libswscale
+  libswresample
+)
+
+set(FFMPEG_LIBRARIES PkgConfig::FFMPEG)
diff --git a/pkgs/by-name/vb/vbam/package.nix b/pkgs/by-name/vb/vbam/package.nix
index ff44a25eb3e6..f24919546914 100644
--- a/pkgs/by-name/vb/vbam/package.nix
+++ b/pkgs/by-name/vb/vbam/package.nix
@@ -22,12 +22,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "visualboyadvance-m";
-  version = "2.1.11";
+  version = "2.2.2";
   src = fetchFromGitHub {
     owner = "visualboyadvance-m";
     repo = "visualboyadvance-m";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OtJ632H449kPRY1i4Ydlcc1tgG00Mv622KrCyJ80OF4=";
+    hash = "sha256-N/NGEOH0StP3cDVhsgfdjE3cHTdrhuCVfuSviLZ3axA=";
   };
 
   nativeBuildInputs = [
@@ -52,6 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
   ];
 
+  postPatch = ''
+    cp ${./FindFFMPEG.cmake} cmake/FindFFMPEG.cmake
+  '';
+
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_FFMPEG" true)
     (lib.cmakeBool "ENABLE_LINK" true)
