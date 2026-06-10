From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtpms: fix building with `-march=x86-64-v4`
Date: Wed, 10 Jun 2026 05:41:26 +0000
Message-ID: <530222.patch.972ffeccf531@nixpkgs.nixlore.dev>
In-Reply-To: <530222@nixpkgs.nixlore.dev>
References: <530222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530222/commits/972ffeccf531af0017aff7b20b5a88d28611ef47
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #528643
https://github.com/stefanberger/libtpms/pull/588
---
 pkgs/by-name/li/libtpms/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libtpms/package.nix b/pkgs/by-name/li/libtpms/package.nix
index caecbaaaacc9..bd26f5b5639d 100644
--- a/pkgs/by-name/li/libtpms/package.nix
+++ b/pkgs/by-name/li/libtpms/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   pkg-config,
   autoreconfHook,
   openssl,
@@ -19,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wCipOOr3LnLq1NqDtxw6hq0VTyniDwp18vBxyET/WGM=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/stefanberger/libtpms/pull/588.patch?full_index=1";
+      hash = "sha256-MVHy0sdg8ywKzu9M4ueRjH786uXQK8al21k8f+mAdR0=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
