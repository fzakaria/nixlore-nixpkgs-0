From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gp{auth,client}: anchor automatic updates on client
Date: Sun, 11 Oct 2026 23:03:50 +0000
Message-ID: <573002.patch.ac42df67bd52@nixpkgs.nixlore.dev>
In-Reply-To: <573002@nixpkgs.nixlore.dev>
References: <573002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573002/commits/ac42df67bd52db31a38876ac39d87dad456de562
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When bumping, we need to make sure gpclient builds as well, otherwise
the tightly coupled pair is effectively broken.

Assisted-by: Codex, GPT-6.1-Sol medium
---
 pkgs/by-name/gp/gpauth/package.nix   | 21 ++++++++-------------
 pkgs/by-name/gp/gpclient/package.nix | 28 +++++++++++++++++-----------
 2 files changed, 25 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index 7480e97f8080..37455c94dfc9 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -1,7 +1,7 @@
 {
   rustPlatform,
   lib,
-  fetchFromGitHub,
+  gpclient,
   glib-networking,
   openssl,
   pkg-config,
@@ -10,25 +10,21 @@
   wrapGAppsHook3,
   stdenv,
   nixosTests,
-  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gpauth";
-  version = "2.6.5";
 
-  src = fetchFromGitHub {
-    owner = "yuezk";
-    repo = "GlobalProtect-openconnect";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-WCCSd20qkDtJ88ru+ufFZrNQZSKkCzYo5fZpbB7Sn7o=";
-    fetchSubmodules = true;
-  };
+  # Anchor automatic updates on gpclient so the bot builds both packages.
+  # nixpkgs-update: no auto update
+  inherit (gpclient)
+    cargoHash
+    src
+    version
+    ;
 
   buildAndTestSubdir = "apps/gpauth";
 
-  cargoHash = "sha256-6+x5SRQHIchtkdYZAZl+b28hMCaiQHrp9i3tMsN3DhE=";
-
   nativeBuildInputs = [
     perl
     pkg-config
@@ -51,7 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = nix-update-script { };
     tests.runtime-tls = nixosTests.gpauth-tls;
   };
 
diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 6c2ea4f66e6f..8883a02e6234 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   stdenv,
+  fetchFromGitHub,
   atk,
   autoconf,
   automake,
@@ -23,6 +24,7 @@
   makeBinaryWrapper,
   net-tools,
   nettle,
+  nix-update-script,
   openresolv,
   openssl,
   p11-kit,
@@ -35,20 +37,24 @@
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gpclient";
+  version = "2.6.5";
 
-  # Keep automatic updates anchored on gpauth so the bot updates both
-  # package outputs in one PR.
-  # nixpkgs-update: no auto update
-  inherit (gpauth)
-    cargoHash
-    src
-    version
-    ;
+  src = fetchFromGitHub {
+    owner = "yuezk";
+    repo = "GlobalProtect-openconnect";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WCCSd20qkDtJ88ru+ufFZrNQZSKkCzYo5fZpbB7Sn7o=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-6+x5SRQHIchtkdYZAZl+b28hMCaiQHrp9i3tMsN3DhE=";
+
+  passthru.updateScript = nix-update-script { };
 
   meta = gpauth.meta // {
-    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
+    # Anchor meta.position here so nixpkgs-update targets gpclient.
     inherit (gpauth.meta) description;
   };
 
@@ -180,4 +186,4 @@ rustPlatform.buildRustPackage {
     wrapProgram "$out/bin/gpclient" \
       --prefix GIO_EXTRA_MODULES : ${glib-networking}/lib/gio/modules
   '';
-}
+})
