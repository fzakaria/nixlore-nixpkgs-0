From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_transmission=5F4:_4.1.0-beta.2_=E2=86=92_4.1.0?=
Date: Fri, 13 Feb 2026 14:57:17 +0000
Message-ID: <490130.patch.6041ae3cfe7b@nixpkgs.nixlore.dev>
In-Reply-To: <490130@nixpkgs.nixlore.dev>
References: <490130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490130/commits/6041ae3cfe7b2d4326be55c051a5fda5c5527e0c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/transmission/transmission/releases/tag/4.1.0-beta.3
https://github.com/transmission/transmission/releases/tag/4.1.0-beta.4
https://github.com/transmission/transmission/releases/tag/4.1.0-beta.5
https://github.com/transmission/transmission/releases/tag/4.1.0
(cherry picked from commit d3f0b664a1205089b8e97e2480e8a218a5e5cc8f)
---
 pkgs/applications/networking/p2p/transmission/4.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index f7b5759d627a..0b91cc805ca3 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -22,6 +22,7 @@
   fmt,
   libpsl,
   miniupnpc,
+  crc32c,
   dht,
   libnatpmp,
   libiconv,
@@ -64,13 +65,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "transmission";
-  version = "4.1.0-beta.2";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "transmission";
     repo = "transmission";
-    rev = finalAttrs.version;
-    hash = "sha256-eGBlXgNQ/6Xt//9KPCNCKAL1jnk/2uRb4nM01Ha68dE=";
+    tag = finalAttrs.version;
+    hash = "sha256-glmwa06+jCyL9G2Rc58Yrvzo+/6Qu3bqwqy02RWgG64=";
     fetchSubmodules = true;
   };
 
@@ -111,10 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Upstream uses different config file name.
     substituteInPlace CMakeLists.txt \
       --replace-fail 'find_package(UtfCpp)' 'find_package(utf8cpp)'
-
-    # Use gettext even on Darwin
-    substituteInPlace libtransmission/utils.h \
-      --replace-fail '#if defined(HAVE_GETTEXT) && !defined(__APPLE__)' '#if defined(HAVE_GETTEXT)'
   '';
 
   nativeBuildInputs = [
@@ -128,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     curl
+    crc32c
     dht
     fast-float
     fmt
