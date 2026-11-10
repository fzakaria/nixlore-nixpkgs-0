From: "Svetlin Ralchev" <iamralch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nice-dcv-client: 2025.0.8846-1 -> 2026.0.14555-1
Date: Tue, 10 Nov 2026 05:24:14 +0000
Message-ID: <585922.patch.4924b42d3ead@nixpkgs.nixlore.dev>
In-Reply-To: <585922@nixpkgs.nixlore.dev>
References: <585922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585922/commits/4924b42d3eadd6203d8d30c5bce07ce6a39fa5f0
X-GitHub-Login: iamralch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2026.0 viewer bundles libavcodec.so.62 and libavutil.so.60 (was .61/.59),
no longer ships libsoup, and now links against libadwaita and libproxy.

Assisted-by: Claude Code:claude-sonnet-5-5
---
 pkgs/by-name/ni/nice-dcv-client/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nice-dcv-client/package.nix b/pkgs/by-name/ni/nice-dcv-client/package.nix
index 49ad07072120..2692cf7fac01 100644
--- a/pkgs/by-name/ni/nice-dcv-client/package.nix
+++ b/pkgs/by-name/ni/nice-dcv-client/package.nix
@@ -14,7 +14,9 @@
   glib-networking,
   gst_all_1,
   gtk4,
+  libadwaita,
   libfido2,
+  libproxy,
   libva,
   lz4,
   pcsclite,
@@ -22,14 +24,14 @@
 }:
 let
   pname = "nice-dcv-client";
-  version = "2025.0.8846-1";
+  version = "2026.0.14555-1";
 in
 stdenv.mkDerivation {
   inherit version pname;
 
   src = fetchurl {
     url = "https://d1uj6qtbmh3dt5.cloudfront.net/${lib.versions.majorMinor version}/Clients/nice-dcv-viewer-${version}.el9.x86_64.rpm";
-    sha256 = "sha256-JYvOxwSQQKjTLvpfpAQe1tqHS4QsshYJyzC5kIFEZLc=";
+    sha256 = "sha256-r9FNZEa2fIQjcJdMFm7XDLgBh3kEbLktw4blZl4Syvk=";
   };
 
   nativeBuildInputs = [
@@ -47,7 +49,9 @@ stdenv.mkDerivation {
     cyrus_sasl
     gdk-pixbuf
     gtk4
+    libadwaita
     libfido2
+    libproxy
     libva
     lz4
     pcsclite
@@ -94,10 +98,9 @@ stdenv.mkDerivation {
 
       mkdir -p $out/lib64/dcvviewer
       mv \
-        ./usr/lib64/dcvviewer/libavcodec.so.61 \
-        ./usr/lib64/dcvviewer/libavutil.so.59 \
+        ./usr/lib64/dcvviewer/libavcodec.so.62 \
+        ./usr/lib64/dcvviewer/libavutil.so.60 \
         ./usr/lib64/dcvviewer/libdcv.so \
-        ./usr/lib64/dcvviewer/libsoup-3.0.so.0 \
         $out/lib64/dcvviewer
 
       mv usr/share $out/
