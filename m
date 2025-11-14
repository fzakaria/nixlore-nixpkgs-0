From: "aware70" <7832566+aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arcan: fix build for ffmpeg 8
Date: Fri, 14 Nov 2025 15:55:36 +0000
Message-ID: <461616.patch.ba29ac05bb45@nixpkgs.nixlore.dev>
In-Reply-To: <461616@nixpkgs.nixlore.dev>
References: <461616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461616/commits/ba29ac05bb45b1062606e5b5fa07c8e31c540d15
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcan/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 0f723a613e20..43dd94383e6d 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -4,6 +4,7 @@
   callPackage,
   cmake,
   espeak-ng,
+  fetchpatch2,
   ffmpeg,
   file,
   freetype,
@@ -163,6 +164,17 @@ stdenv.mkDerivation (finalAttrs: {
       popd
     '';
 
+  patches = [
+    # Upstream patch to support ffmpeg 8
+    (fetchpatch2 {
+      name = "0001-build-fix-build-with-latest-ffmpeg.patch";
+      url = "https://chiselapp.com/user/letoram/repository/arcan/vpatch?from=cc6f24de2134282a&to=25bbde5eec7033d3";
+      hash = "sha256-i8d/X/xmEGWpO9fG6BerW//JnosPwDolXvMFsuv39IM=";
+      stripLen = 1;
+      extraPrefix = "src/";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace ./src/platform/posix/paths.c \
       --replace-fail "/usr/bin" "$out/bin" \
