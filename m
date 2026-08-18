From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] curlMinimal: disable scpSupport
Date: Tue, 18 Aug 2026 15:51:34 +0000
Message-ID: <553976.patch.ae9d4825c05b@nixpkgs.nixlore.dev>
In-Reply-To: <553976@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976/commits/ae9d4825c05b2c073ab2219941230c45830b13f9
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix             | 1 +
 pkgs/by-name/cu/curl/package.nix              | 1 +
 pkgs/by-name/cu/curlMinimal/package.nix       | 2 +-
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix | 1 -
 pkgs/top-level/all-packages.nix               | 1 +
 5 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 6dd6d646779a..342f7cb8c38f 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -115,6 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
       (curlMinimal.override {
         # TODO: remove this override on staging
         gssSupport = true;
+        scpSupport = !stdenv.hostPlatform.isSunOS;
       })
       expat
       libarchive
diff --git a/pkgs/by-name/cu/curl/package.nix b/pkgs/by-name/cu/curl/package.nix
index 145a2019ce1e..809af22af027 100644
--- a/pkgs/by-name/cu/curl/package.nix
+++ b/pkgs/by-name/cu/curl/package.nix
@@ -12,6 +12,7 @@ curlMinimal.override (
     http3Support = true;
     idnSupport = true;
     pslSupport = true;
+    scpSupport = !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin;
     zstdSupport = true;
 
     gssSupport = !(curlMinimal.override { gssSupport = true; }).meta.broken;
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 06d7d0327d6a..d3c82ebcacac 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -34,7 +34,7 @@
   libpsl,
   rtmpSupport ? false,
   rtmpdump,
-  scpSupport ? zlibSupport && !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin,
+  scpSupport ? false,
   libssh2,
   rustlsSupport ? false,
   rustls-ffi,
diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index b38eb0f8d97e..4342f0feea26 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
       # Avoid messing with libnghttp2.
       curl_ = curlMinimal.override (prevArgs: {
         http2Support = false;
-        scpSupport = false;
       });
 
       unpackScript = writeText "bootstrap-tools-unpack.sh" ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d3fe531d43d..3290f7c43b5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -618,6 +618,7 @@ with pkgs;
             byacc = buildPackages.byacc.override { fetchurl = stdenv.fetchurlBoot; };
             keyutils = buildPackages.keyutils.override { fetchurl = stdenv.fetchurlBoot; };
           };
+          scpSupport = !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin;
           nghttp2 = buildPackages.nghttp2.override {
             fetchurl = stdenv.fetchurlBoot;
             inherit pkg-config;
