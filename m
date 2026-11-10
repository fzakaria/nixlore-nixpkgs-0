From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gluesql: fix build with system zstd
Date: Tue, 10 Nov 2026 19:57:17 +0000
Message-ID: <586349.patch.815022ee9c8a@nixpkgs.nixlore.dev>
In-Reply-To: <586349@nixpkgs.nixlore.dev>
References: <586349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586349/commits/815022ee9c8ab7c1601d98ae7c47c98c0bd0ab04
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gluesql/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gl/gluesql/package.nix b/pkgs/by-name/gl/gluesql/package.nix
index f9653377c124..5de972024403 100644
--- a/pkgs/by-name/gl/gluesql/package.nix
+++ b/pkgs/by-name/gl/gluesql/package.nix
@@ -6,6 +6,8 @@
   python3,
   gitMinimal,
   versionCheckHook,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,9 +22,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    pkg-config
     python3
   ];
 
+  buildInputs = [ zstd ];
+
   nativeCheckInputs = [
     gitMinimal
   ];
