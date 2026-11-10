From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leftwm-theme: fix build with system libgit2
Date: Tue, 10 Nov 2026 15:10:35 +0000
Message-ID: <586172.patch.6add97cda521@nixpkgs.nixlore.dev>
In-Reply-To: <586172@nixpkgs.nixlore.dev>
References: <586172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586172/commits/6add97cda5215982493dd78de9c1eebdce725601
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leftwm-theme/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/leftwm-theme/package.nix b/pkgs/by-name/le/leftwm-theme/package.nix
index ce20b8c0696f..69c3af43925e 100644
--- a/pkgs/by-name/le/leftwm-theme/package.nix
+++ b/pkgs/by-name/le/leftwm-theme/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   openssl,
   pkg-config,
+  libgit2,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,7 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    libgit2
+  ];
 
   env = {
     OPENSSL_NO_VENDOR = 1;
