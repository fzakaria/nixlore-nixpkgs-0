From: "torstenboettjer" <torsten.boettjer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rescile-ce: add required attributes and format
Date: Wed, 08 Jul 2026 16:31:16 +0000
Message-ID: <539662.patch.d0fd6280fbca@nixpkgs.nixlore.dev>
In-Reply-To: <539662@nixpkgs.nixlore.dev>
References: <539662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539662/commits/d0fd6280fbca634fcc02d2bf6ce1566ca7f9bb8d
X-GitHub-Login: torstenboettjer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rescile-ce/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/rescile-ce/package.nix b/pkgs/by-name/re/rescile-ce/package.nix
index b63b71ad9f67..71b05fd66893 100644
--- a/pkgs/by-name/re/rescile-ce/package.nix
+++ b/pkgs/by-name/re/rescile-ce/package.nix
@@ -1,9 +1,9 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  patchelf,
-  testers,
+{ lib
+, stdenv
+, fetchurl
+, patchelf
+, testers
+,
 }:
 
 let
@@ -28,7 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (platform) url hash;
   };
 
-  # Since we are downloading a bare binary, we prevent Nix from trying to unpack it like a tarball
+  # These MUST be top-level attributes
+  strictDeps = true;
+  __structuredAttrs = true;
+
   dontUnpack = true;
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ patchelf ];
