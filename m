From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semtools: fix build with system oniguruma and zstd
Date: Tue, 10 Nov 2026 16:07:06 +0000
Message-ID: <586212.patch.dfdd88431945@nixpkgs.nixlore.dev>
In-Reply-To: <586212@nixpkgs.nixlore.dev>
References: <586212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586212/commits/dfdd88431945564d018f8c5b5bb84b128cb9c7bf
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semtools/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/semtools/package.nix b/pkgs/by-name/se/semtools/package.nix
index 76b28a1696a0..e303c18800b7 100644
--- a/pkgs/by-name/se/semtools/package.nix
+++ b/pkgs/by-name/se/semtools/package.nix
@@ -3,9 +3,11 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  oniguruma,
   openssl,
   pkg-config,
   protobuf,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,7 +28,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     protobuf
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    oniguruma
+    openssl
+    zstd
+  ];
 
   checkFlags = [
     # Require network
