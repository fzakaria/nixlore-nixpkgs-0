From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] isabelle: revert patchelf to fix rpath problems
Date: Wed, 02 Dec 2026 22:02:40 +0000
Message-ID: <596822.patch.0bb9c0b5914d@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822/commits/0bb9c0b5914deafb765b099a7646c3c100d772c1
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #577820
---
 pkgs/by-name/is/isabelle/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 4e0f08cffbe3..d9e65910baa0 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -28,11 +28,23 @@
   fetchhg,
   electron,
   writableTmpDirAsHomeHook,
+  patchelf,
 }:
 
 let
   java = openjdk21;
 
+  #FIXME: avoid pulling explicit patchelf after resolving https://github.com/NixOS/patchelf/pull/672
+  patchelf' = patchelf.overrideAttrs (
+    finalAttrs: previousAttrs: {
+      version = "0.15.2";
+      src = fetchurl {
+        url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
+        hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+      };
+    }
+  );
+
   platforms = {
     x86_64-linux = "x86_64-linux";
     aarch64-linux = "arm64-linux";
@@ -161,6 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
       };
 
   nativeBuildInputs = [
+    patchelf'
     java
     copyDesktopItems
     writableTmpDirAsHomeHook
