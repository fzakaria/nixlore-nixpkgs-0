From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xournalpp: 1.2.10 -> 1.3.0
Date: Mon, 22 Dec 2025 15:52:59 +0000
Message-ID: <473343.patch.5f07b4d4f473@nixpkgs.nixlore.dev>
In-Reply-To: <473343@nixpkgs.nixlore.dev>
References: <473343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473343/commits/5f07b4d4f473143fa4a32fc0d2ac4418a7997adf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1febbc71850f8e0a1e09c76a23a9e2ea80ff2070)
---
 pkgs/by-name/xo/xournalpp/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xo/xournalpp/package.nix b/pkgs/by-name/xo/xournalpp/package.nix
index 11f21e9c1004..ef0a067b4f4f 100644
--- a/pkgs/by-name/xo/xournalpp/package.nix
+++ b/pkgs/by-name/xo/xournalpp/package.nix
@@ -7,6 +7,7 @@
   gettext,
   wrapGAppsHook3,
   pkg-config,
+  help2man,
 
   adwaita-icon-theme,
   alsa-lib,
@@ -22,6 +23,7 @@
   pcre,
   poppler,
   portaudio,
+  qpdf,
   zlib,
   # plugins
   withLua ? true,
@@ -31,25 +33,21 @@
 
 stdenv.mkDerivation rec {
   pname = "xournalpp";
-  version = "1.2.10";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "xournalpp";
     repo = "xournalpp";
     rev = "v${version}";
-    hash = "sha256-3M7ycbwKSmu8WUqC3anAi6GLPOex7gEndw/tDv0Ri7Q=";
+    hash = "sha256-ds86+Tw3fSAUVs83g5z/7grv8HEzVKYDWUwvY6nGaug=";
   };
 
-  postPatch = ''
-    substituteInPlace src/util/Stacktrace.cpp \
-      --replace-fail "addr2line" "${binutils}/bin/addr2line"
-  '';
-
   nativeBuildInputs = [
     cmake
     gettext
     pkg-config
     wrapGAppsHook3
+    help2man
   ];
 
   buildInputs =
@@ -68,6 +66,7 @@ stdenv.mkDerivation rec {
       pcre
       poppler
       portaudio
+      qpdf
       zlib
     ]
     ++ lib.optional withLua lua5_3;
