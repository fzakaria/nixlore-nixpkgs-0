From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad: use rust-jemalloc-sys to fix 16k pagesize
Date: Thu, 30 Jul 2026 19:47:21 +0000
Message-ID: <547511.patch.76b406e9ebc1@nixpkgs.nixlore.dev>
In-Reply-To: <547511@nixpkgs.nixlore.dev>
References: <547511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547511/commits/76b406e9ebc1bfa8eb6b123c9f8a8426c5edb1d5
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes running mullvad daemon on Apple Silicon hardware.

Closes #547489
---
 pkgs/by-name/mu/mullvad/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
index abb0d78c5703..6a15360f5e88 100644
--- a/pkgs/by-name/mu/mullvad/package.nix
+++ b/pkgs/by-name/mu/mullvad/package.nix
@@ -11,6 +11,7 @@
   libnftnl,
   pkg-config,
   protobuf,
+  rust-jemalloc-sys,
   versionCheckHook,
 }:
 
@@ -70,15 +71,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     protobuf
   ];
 
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      dbus.dev
-      libmnl
-      libnftnl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.libpcap
-    ];
+  buildInputs = [
+    rust-jemalloc-sys
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    dbus.dev
+    libmnl
+    libnftnl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.libpcap
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     compdir=$(mktemp -d)
