From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] unbound: fix build with SWIG 4.5
Date: Mon, 16 Nov 2026 08:25:09 +0000
Message-ID: <588926.patch.687d2620e4f8@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/687d2620e4f84997fdd42dcbfb57fc7a9b289690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unbound/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index f0d06cfa11f0..02dc97ff460e 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   openssl,
   nettle,
   expat,
@@ -73,6 +74,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2CcDPUwzBRjRFzkXVinc7N956Cieb5QSS3BqDfFGgz0=";
   };
 
+  # Fix build with SWIG 4.5
+  # FIXME: remove after update
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/NLnetLabs/unbound/commit/93a56205cfa6b9a6d34db7245aa71e5ca67d1fd7.diff";
+      includes = [ "pythonmod/*" ];
+      hash = "sha256-hHCFnoDgXUItZPSqP3pmdBz3GC/tujQrVND9LmMAf/8=";
+    })
+  ];
+
   outputs = [
     "out"
     "lib"
