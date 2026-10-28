From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] isabelle: revert patchelf to fix rpath problems
Date: Wed, 28 Oct 2026 10:17:06 +0000
Message-ID: <579996.patch.77514b9c3a87@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996/commits/77514b9c3a87bf484b4c045115bfea2ca17b7529
X-GitHub-Login: jvanbruegge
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
