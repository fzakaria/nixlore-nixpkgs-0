From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] libqmi: enable strictDeps
Date: Mon, 04 May 2026 09:24:33 +0000
Message-ID: <516396.patch.98d8c8567181@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/98d8c8567181f5a38badd6cac81b315fdeaad539
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libqmi/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
index 9496dfd36be8..d0bd6bb1d99d 100644
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -15,6 +15,7 @@
   mesonEmulatorHook,
   libgudev,
   bash-completion,
+  bashNonInteractive,
   libmbim,
   libqrtr-glib,
   buildPackages,
@@ -41,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bJbNfnKVJuhy/6EJgu5b7t6vxNTex/5heTzMzTzVREw=";
   };
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -62,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bash-completion
+    bashNonInteractive # otherwise $out/bin/qmi-network has impure #!/bin/sh shebang.
     libmbim
   ]
   ++ lib.optionals withIntrospection [
@@ -75,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
     libqrtr-glib
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dudevdir=${placeholder "out"}/lib/udev"
     (lib.mesonBool "gtk_doc" withIntrospection)
