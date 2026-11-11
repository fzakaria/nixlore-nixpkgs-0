From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icm: fix build with system oniguruma and sqlite
Date: Wed, 11 Nov 2026 18:48:08 +0000
Message-ID: <586855.patch.95c4add2582a@nixpkgs.nixlore.dev>
In-Reply-To: <586855@nixpkgs.nixlore.dev>
References: <586855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586855/commits/95c4add2582a37b83c06275ff57ed6ebb4284dac
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icm/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ic/icm/package.nix b/pkgs/by-name/ic/icm/package.nix
index 4c8a0c7ef18b..43335de93ce6 100644
--- a/pkgs/by-name/ic/icm/package.nix
+++ b/pkgs/by-name/ic/icm/package.nix
@@ -8,6 +8,8 @@
   openssl,
   nix-update-script,
   onnxruntime,
+  oniguruma,
+  sqlite,
   versionCheckHook,
 }:
 
@@ -33,6 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     onnxruntime
+    oniguruma
+    sqlite
   ];
 
   # Build the HTTP dashboard
