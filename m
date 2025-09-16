From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libmusicbrainz3: drop
Date: Tue, 16 Sep 2025 02:26:12 +0000
Message-ID: <443319.patch.7ae890f16ea7@nixpkgs.nixlore.dev>
In-Reply-To: <443319@nixpkgs.nixlore.dev>
References: <443319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443319/commits/7ae890f16ea7f3b3b8e709da921d003b25a7379c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libmusicbrainz/default.nix      | 40 -------------------
 .../libraries/libmusicbrainz/v3-darwin.patch  | 22 ----------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 1 insertion(+), 64 deletions(-)
 delete mode 100644 pkgs/development/libraries/libmusicbrainz/default.nix
 delete mode 100644 pkgs/development/libraries/libmusicbrainz/v3-darwin.patch

diff --git a/pkgs/development/libraries/libmusicbrainz/default.nix b/pkgs/development/libraries/libmusicbrainz/default.nix
deleted file mode 100644
index d5df1f113222..000000000000
--- a/pkgs/development/libraries/libmusicbrainz/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  neon,
-  libdiscid,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libmusicbrainz";
-  version = "3.0.3";
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    neon
-    libdiscid
-  ];
-
-  src = fetchurl {
-    url = "ftp://ftp.musicbrainz.org/pub/musicbrainz/${pname}-${version}.tar.gz";
-    sha256 = "1i9qly13bwwmgj68vma766hgvsd1m75236haqsp9zgh5znlmkm3z";
-  };
-
-  patches = [
-    # Fix spacing around string literal for modern clang
-    ./v3-darwin.patch
-  ];
-
-  meta = with lib; {
-    homepage = "http://musicbrainz.org/doc/libmusicbrainz";
-    description = "MusicBrainz Client Library (3.x version)";
-    longDescription = ''
-      The libmusicbrainz (also known as mb_client or MusicBrainz Client
-      Library) is a development library geared towards developers who wish to
-      add MusicBrainz lookup capabilities to their applications.'';
-    platforms = platforms.all;
-    license = licenses.lgpl21;
-  };
-}
diff --git a/pkgs/development/libraries/libmusicbrainz/v3-darwin.patch b/pkgs/development/libraries/libmusicbrainz/v3-darwin.patch
deleted file mode 100644
index af97eaff1ed3..000000000000
--- a/pkgs/development/libraries/libmusicbrainz/v3-darwin.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/webservice.cpp b/src/webservice.cpp
-index 3a36167..df14812 100644
---- a/src/webservice.cpp
-+++ b/src/webservice.cpp
-@@ -184,7 +184,7 @@ WebService::get(const std::string &entity,
- 	if (!sess) 
- 		throw WebServiceError("ne_session_create() failed.");
- 	ne_set_server_auth(sess, httpAuth, this);
--	ne_set_useragent(sess, PACKAGE"/"VERSION);
-+	ne_set_useragent(sess, PACKAGE "/" VERSION);
- 	
- 	// Use proxy server
- 	if (!d->proxyHost.empty()) {
-@@ -269,7 +269,7 @@ WebService::post(const std::string &entity,
- 	if (!sess) 
- 		throw WebServiceError("ne_session_create() failed.");
- 	ne_set_server_auth(sess, httpAuth, this);
--	ne_set_useragent(sess, PACKAGE"/"VERSION);
-+	ne_set_useragent(sess, PACKAGE "/" VERSION);
- 
- 	// Use proxy server
- 	if (!d->proxyHost.empty()) {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5d903ac3ed8b..a4ccecbed5aa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1314,6 +1314,7 @@ mapAliases {
   libjpeg_drop = throw "'libjpeg_drop' has been renamed to/replaced by 'libjpeg_original'"; # Converted to throw 2024-10-17
   liblastfm = throw "'liblastfm' has been renamed to/replaced by 'libsForQt5.liblastfm'"; # Converted to throw 2024-10-17
   libmp3splt = throw "'libmp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
+  libmusicbrainz3 = throw "libmusicbrainz3 has been removed as it was obsolete and unused"; # Added 2025-09-16
   libmx = throw "'libmx' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   liboop = throw "liboop has been removed as it is unmaintained upstream."; # Added 2024-08-14
   libosmo-sccp = libosmo-sigtran; # Added 2024-12-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f042d1bac250..03f04766c314 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8183,8 +8183,6 @@ with pkgs;
 
   libmicrohttpd = libmicrohttpd_1_0;
 
-  libmusicbrainz3 = callPackage ../development/libraries/libmusicbrainz { };
-
   libmusicbrainz5 = callPackage ../development/libraries/libmusicbrainz/5.x.nix { };
 
   libmusicbrainz = libmusicbrainz5;
