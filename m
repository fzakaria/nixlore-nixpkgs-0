From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcap: pin to go 1.26.9
Date: Tue, 20 Oct 2026 17:37:41 +0000
Message-ID: <576487.patch.f18cb41bd63a@nixpkgs.nixlore.dev>
In-Reply-To: <576487@nixpkgs.nixlore.dev>
References: <576487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576487/commits/f18cb41bd63a25f56dc2d08cbe30d3ec79fe805f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebuild avoidance for eMudhra cert fallout
---
 pkgs/by-name/li/libcap/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
index b47bcd1ce674..e4c0cd9ab932 100644
--- a/pkgs/by-name/li/libcap/package.nix
+++ b/pkgs/by-name/li/libcap/package.nix
@@ -28,6 +28,20 @@
 
 assert usePam -> pam != null;
 
+let
+  # rebuild avoidance, revert on staging
+  overrideGo =
+    go:
+    go.overrideAttrs (
+      finalAttrs: _prevAttrs: {
+        version = "1.26.9";
+        src = fetchurl {
+          url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
+          hash = "sha256-lzXX3Ntls10/pXfwQGRzfAO4nPGitx5uaf4vPG+f1Mo=";
+        };
+      }
+    );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcap";
   version = "2.78";
@@ -51,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = lib.optionals withGo [
-    go
+    (overrideGo go)
   ];
 
   buildInputs = lib.optional usePam pam;
@@ -106,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   disallowedReferences = lib.optionals withGo [
-    pkgsBuildHost.go
+    (overrideGo pkgsBuildHost.go)
   ];
 
   passthru.tests = {
