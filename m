From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] privoxy: migrate to by-name
Date: Tue, 09 Jun 2026 01:25:00 +0000
Message-ID: <529731.patch.c20f86c3286d@nixpkgs.nixlore.dev>
In-Reply-To: <529731@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731/commits/c20f86c3286dd6c954054e0bde74ba31e5e9e461
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/privoxy/package.nix       | 62 ++++++++++++++++++++++
 pkgs/tools/networking/privoxy/default.nix | 63 -----------------------
 pkgs/top-level/all-packages.nix           |  4 --
 3 files changed, 62 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/pr/privoxy/package.nix
 delete mode 100644 pkgs/tools/networking/privoxy/default.nix

diff --git a/pkgs/by-name/pr/privoxy/package.nix b/pkgs/by-name/pr/privoxy/package.nix
new file mode 100644
index 000000000000..9366d62919f0
--- /dev/null
+++ b/pkgs/by-name/pr/privoxy/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  nixosTests,
+  fetchpatch,
+  fetchurl,
+  autoreconfHook,
+  zlib,
+  pcre2,
+  w3m-batch,
+  man,
+  openssl,
+  brotli,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "privoxy";
+  version = "4.1.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/ijbswa/Sources/${finalAttrs.version}%20%28stable%29/privoxy-${finalAttrs.version}-stable-src.tar.gz";
+    hash = "sha256-I+RoblhIx0y2gMCcKBHwNXc57P5kH5xAcu5COZCSyXs=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    w3m-batch
+    man
+  ];
+
+  buildInputs = [
+    zlib
+    pcre2
+    openssl
+    brotli
+  ];
+
+  makeFlags = [ "STRIP=" ];
+  configureFlags = [
+    "--with-openssl"
+    "--with-brotli"
+    "--enable-external-filters"
+    "--enable-compression"
+  ];
+
+  postInstall = ''
+    rm -r $out/var
+  '';
+
+  passthru.tests.privoxy = nixosTests.privoxy;
+
+  meta = {
+    homepage = "https://www.privoxy.org/";
+    description = "Non-caching web proxy with advanced filtering capabilities";
+    # When linked with mbedtls, the license becomes GPLv3 (or later), otherwise
+    # GPLv2 (or later). See https://www.privoxy.org/user-manual/copyright.html
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+    mainProgram = "privoxy";
+  };
+})
diff --git a/pkgs/tools/networking/privoxy/default.nix b/pkgs/tools/networking/privoxy/default.nix
deleted file mode 100644
index a0e3a713c9ac..000000000000
--- a/pkgs/tools/networking/privoxy/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  nixosTests,
-  fetchpatch,
-  fetchurl,
-  autoreconfHook,
-  zlib,
-  pcre2,
-  w3m,
-  man,
-  openssl,
-  brotli,
-}:
-
-stdenv.mkDerivation rec {
-
-  pname = "privoxy";
-  version = "4.1.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/ijbswa/Sources/${version}%20%28stable%29/${pname}-${version}-stable-src.tar.gz";
-    sha256 = "sha256-I+RoblhIx0y2gMCcKBHwNXc57P5kH5xAcu5COZCSyXs=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    w3m
-    man
-  ];
-  buildInputs = [
-    zlib
-    pcre2
-    openssl
-    brotli
-  ];
-
-  makeFlags = [ "STRIP=" ];
-  configureFlags = [
-    "--with-openssl"
-    "--with-brotli"
-    "--enable-external-filters"
-    "--enable-compression"
-  ];
-
-  postInstall = ''
-    rm -r $out/var
-  '';
-
-  passthru.tests.privoxy = nixosTests.privoxy;
-
-  meta = {
-    homepage = "https://www.privoxy.org/";
-    description = "Non-caching web proxy with advanced filtering capabilities";
-    # When linked with mbedtls, the license becomes GPLv3 (or later), otherwise
-    # GPLv2 (or later). See https://www.privoxy.org/user-manual/copyright.html
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-    mainProgram = "privoxy";
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bed7cc349ca..854e0119c3ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3055,10 +3055,6 @@ with pkgs;
     libxml2 = libxml2Python;
   };
 
-  privoxy = callPackage ../tools/networking/privoxy {
-    w3m = w3m-batch;
-  };
-
   tartube-yt-dlp = tartube.override {
     youtube-dl = yt-dlp;
   };
