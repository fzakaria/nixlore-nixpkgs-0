From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libmusicbrainz: move to `by-name`
Date: Tue, 16 Sep 2025 02:26:15 +0000
Message-ID: <443319.patch.443539a91c24@nixpkgs.nixlore.dev>
In-Reply-To: <443319@nixpkgs.nixlore.dev>
References: <443319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443319/commits/443539a91c246cbbf76cca57fdbb9cbb20b78be6
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmusicbrainz/package.nix    | 58 +++++++++++++++++++
 .../libraries/libmusicbrainz/5.x.nix          | 58 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/li/libmusicbrainz/package.nix
 delete mode 100644 pkgs/development/libraries/libmusicbrainz/5.x.nix

diff --git a/pkgs/by-name/li/libmusicbrainz/package.nix b/pkgs/by-name/li/libmusicbrainz/package.nix
new file mode 100644
index 000000000000..8b6a622965c8
--- /dev/null
+++ b/pkgs/by-name/li/libmusicbrainz/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  neon,
+  libdiscid,
+  libxml2,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  version = "5.1.0";
+  pname = "libmusicbrainz";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    neon
+    libdiscid
+    libxml2
+  ];
+
+  src = fetchFromGitHub {
+    owner = "metabrainz";
+    repo = "libmusicbrainz";
+    sha256 = "0ah9kaf3g3iv1cps2vs1hs33nfbjfx1xscpjgxr1cg28p4ri6jhq";
+    rev = "release-${version}";
+  };
+
+  patches = [
+    # Fix build with libxml2 2.12
+    (fetchpatch {
+      url = "https://github.com/metabrainz/libmusicbrainz/commit/9ba00067a15479a52262a5126bcb6889da5884b7.patch";
+      hash = "sha256-4VxTohLpjUNnNZGIoRpBjUz71mLP3blg4oFL7itnJnY=";
+    })
+    (fetchpatch {
+      url = "https://github.com/metabrainz/libmusicbrainz/commit/558c9ba0e6d702d5c877f75be98176f57abf1b02.patch";
+      hash = "sha256-hKYY4BJLh/Real3NugLwzc4gPBQ3NB/F63iI/aV8Wh8=";
+    })
+  ];
+
+  dontUseCmakeBuildDir = true;
+
+  meta = with lib; {
+    homepage = "http://musicbrainz.org/doc/libmusicbrainz";
+    description = "MusicBrainz Client Library (5.x version)";
+    longDescription = ''
+      The libmusicbrainz (also known as mb_client or MusicBrainz Client
+      Library) is a development library geared towards developers who wish to
+      add MusicBrainz lookup capabilities to their applications.'';
+    platforms = platforms.all;
+    license = licenses.lgpl21;
+  };
+}
diff --git a/pkgs/development/libraries/libmusicbrainz/5.x.nix b/pkgs/development/libraries/libmusicbrainz/5.x.nix
deleted file mode 100644
index 8b6a622965c8..000000000000
--- a/pkgs/development/libraries/libmusicbrainz/5.x.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  neon,
-  libdiscid,
-  libxml2,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  version = "5.1.0";
-  pname = "libmusicbrainz";
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    neon
-    libdiscid
-    libxml2
-  ];
-
-  src = fetchFromGitHub {
-    owner = "metabrainz";
-    repo = "libmusicbrainz";
-    sha256 = "0ah9kaf3g3iv1cps2vs1hs33nfbjfx1xscpjgxr1cg28p4ri6jhq";
-    rev = "release-${version}";
-  };
-
-  patches = [
-    # Fix build with libxml2 2.12
-    (fetchpatch {
-      url = "https://github.com/metabrainz/libmusicbrainz/commit/9ba00067a15479a52262a5126bcb6889da5884b7.patch";
-      hash = "sha256-4VxTohLpjUNnNZGIoRpBjUz71mLP3blg4oFL7itnJnY=";
-    })
-    (fetchpatch {
-      url = "https://github.com/metabrainz/libmusicbrainz/commit/558c9ba0e6d702d5c877f75be98176f57abf1b02.patch";
-      hash = "sha256-hKYY4BJLh/Real3NugLwzc4gPBQ3NB/F63iI/aV8Wh8=";
-    })
-  ];
-
-  dontUseCmakeBuildDir = true;
-
-  meta = with lib; {
-    homepage = "http://musicbrainz.org/doc/libmusicbrainz";
-    description = "MusicBrainz Client Library (5.x version)";
-    longDescription = ''
-      The libmusicbrainz (also known as mb_client or MusicBrainz Client
-      Library) is a development library geared towards developers who wish to
-      add MusicBrainz lookup capabilities to their applications.'';
-    platforms = platforms.all;
-    license = licenses.lgpl21;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4b71a3845d3..857018200432 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8183,8 +8183,6 @@ with pkgs;
 
   libmicrohttpd = libmicrohttpd_1_0;
 
-  libmusicbrainz = callPackage ../development/libraries/libmusicbrainz/5.x.nix { };
-
   libosmscout = libsForQt5.callPackage ../development/libraries/libosmscout { };
 
   libpeas = callPackage ../development/libraries/libpeas { };
