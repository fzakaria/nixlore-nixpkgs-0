From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rasdaemon: 0.8.3 -> 0.8.4
Date: Thu, 20 Nov 2025 11:38:44 +0000
Message-ID: <463451.patch.d0a2d04016c9@nixpkgs.nixlore.dev>
In-Reply-To: <463451@nixpkgs.nixlore.dev>
References: <463451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463451/commits/d0a2d04016c9067e29467639244fcd787c680ba4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mchehab/rasdaemon/compare/v0.8.3...v0.8.4

Changelog: https://github.com/mchehab/rasdaemon/releases/tag/v0.8.4
---
 pkgs/by-name/ra/rasdaemon/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
index 8a58170589fe..07cbc1bf030a 100644
--- a/pkgs/by-name/ra/rasdaemon/package.nix
+++ b/pkgs/by-name/ra/rasdaemon/package.nix
@@ -1,11 +1,11 @@
 {
   autoreconfHook,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   libtraceevent,
   nix-update-script,
   nixosTests,
+  pciutils,
   perl,
   pkg-config,
   sqlite,
@@ -17,24 +17,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rasdaemon";
-  version = "0.8.3";
+  version = "0.8.4";
 
   src = fetchFromGitHub {
     owner = "mchehab";
     repo = "rasdaemon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SpMNkeJkjaWteWsIScRnzNILf+PtVu1sX9e6ctwm3G0=";
+    hash = "sha256-rk4CZrWQRe2wsx8/eXP0BIeaU/Gxmcb+Kry5F8t4YKQ=";
   };
 
-  patches = [
-    # https://github.com/mchehab/rasdaemon/pull/212
-    (fetchpatch {
-      name = "fix_buffer_overflow_in_add_event_handler_read.patch";
-      url = "https://github.com/mchehab/rasdaemon/commit/46bed1b6845bcb560d760b4cacea7df67cd6d1fd.patch";
-      hash = "sha256-5T5U2i0i/7MpHzqpPq6mn2ghSUj9O6BzY11VcySgCMo=";
-    })
-  ];
-
   strictDeps = true;
 
   enableParallelBuilding = true;
@@ -51,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
         DBDSQLite
       ]
     ))
+    pciutils
     sqlite
   ]
   ++ lib.optionals enableDmidecode [
