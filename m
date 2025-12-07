From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsprogs: patch python shebangs for `xfs_scrub_all` and `xfs_protofile`
Date: Sun, 07 Dec 2025 21:38:16 +0000
Message-ID: <468798.patch.96dde2751bd4@nixpkgs.nixlore.dev>
In-Reply-To: <468798@nixpkgs.nixlore.dev>
References: <468798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468798/commits/96dde2751bd4bd96fca09949c38395c0d55e7c65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b40e85fd42aec18da71809ced4d982791825fb91)
---
 pkgs/by-name/xf/xfsprogs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/xf/xfsprogs/package.nix b/pkgs/by-name/xf/xfsprogs/package.nix
index 61698c6b9176..8a2ce99b307e 100644
--- a/pkgs/by-name/xf/xfsprogs/package.nix
+++ b/pkgs/by-name/xf/xfsprogs/package.nix
@@ -12,6 +12,7 @@
   inih,
   liburcu,
   nixosTests,
+  python3,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-Ww9WqB9kEyYmb3Yq6KVjsp2Vzbzag7x5OPaM4SLx7dk=";
   };
 
+  postPatch = ''
+    substituteInPlace {./scrub/xfs_scrub_all.py.in,./mkfs/xfs_protofile.py.in}\
+      --replace-fail '#!/usr/bin/python3' '#!/usr/bin/env python3'
+  '';
+
   outputs = [
     "bin"
     "dev"
@@ -43,6 +49,7 @@ stdenv.mkDerivation rec {
     icu
     inih
     liburcu
+    (python3.withPackages (ps: [ ps.dbus-python ]))
   ];
   propagatedBuildInputs = [ libuuid ]; # Dev headers include <uuid/uuid.h>
 
