From: "drazere" <78786391+drazere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sunshine: fix build with prebuilt ffmpeg bundle and glad python env
Date: Tue, 16 Jun 2026 08:25:07 +0000
Message-ID: <532231.patch.ad2b6ded7de8@nixpkgs.nixlore.dev>
In-Reply-To: <532231@nixpkgs.nixlore.dev>
References: <532231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532231/commits/ad2b6ded7de8ea6cf934cec344e548e4c809fcc3
X-GitHub-Login: drazere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's cmake now expects a pre-extracted ffmpeg binary tarball rather
than picking up ffmpeg from the environment. Fetch the matching release
artifact from LizardByte/build-deps and pre-extract it via runCommand,
then pass it in via FFMPEG_PREPARED_BINARIES.

GLAD's cmake also attempts a pip install at build time, which fails in
the sandbox. Work around this by setting GLAD_SKIP_PIP_INSTALL and
providing an explicit Python interpreter (python3.withPackages) that
already has jinja2 and setuptools available, pointed to via
Python_EXECUTABLE.
---
 pkgs/by-name/su/sunshine/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 3ba1ec314955..7792ce8c8061 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -56,10 +56,26 @@
   cudaPackages ? { },
   apple-sdk_15,
   qt6,
+  fetchurl,
+  runCommand,
+  python3Packages,
 }:
 let
   inherit (stdenv.hostPlatform) isDarwin isLinux;
   stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  ffmpegBundle = fetchurl {
+    url = "https://github.com/LizardByte/build-deps/releases/download/v2026.516.30821/Linux-x86_64-ffmpeg.tar.gz";
+    hash = "sha256-wyMZ/MKGe+/o/zria006WDeMOpwb/vkCnJlpMhw7xuw=";
+  };
+
+  ffmpegPrepared = runCommand "sunshine-ffmpeg" {} ''
+    mkdir -p $out
+    tar -xzf ${ffmpegBundle} -C $out
+  '';
+  gladPython = python3.withPackages (ps: with ps; [
+    jinja2
+    setuptools
+  ]);
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "sunshine";
@@ -126,7 +142,7 @@ stdenv'.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    python3
+    gladPython
     makeWrapper
     qt6.wrapQtAppsHook
   ]
@@ -208,6 +224,9 @@ stdenv'.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "SUNSHINE_PUBLISHER_NAME" "nixpkgs")
     (lib.cmakeFeature "SUNSHINE_PUBLISHER_WEBSITE" "https://nixos.org")
     (lib.cmakeFeature "SUNSHINE_PUBLISHER_ISSUE_URL" "https://github.com/NixOS/nixpkgs/issues")
+    (lib.cmakeFeature "FFMPEG_PREPARED_BINARIES" "${ffmpegPrepared}/ffmpeg")
+    (lib.cmakeBool "GLAD_SKIP_PIP_INSTALL" true)
+    (lib.cmakeFeature "Python_EXECUTABLE" "${gladPython}/bin/python3")
   ]
   # upstream tries to use systemd and udev packages to find these directories in FHS; set the paths explicitly instead
   ++ lib.optionals isLinux [
