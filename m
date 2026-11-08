From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aiken: add zstd and libgit2 to buildInputs
Date: Sun, 08 Nov 2026 10:29:15 +0000
Message-ID: <584892.patch.ae2a5b1faa04@nixpkgs.nixlore.dev>
In-Reply-To: <584892@nixpkgs.nixlore.dev>
References: <584892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584892/commits/ae2a5b1faa04db98b70cdc441f30e232123f7006
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aiken/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/aiken/package.nix b/pkgs/by-name/ai/aiken/package.nix
index 8b09d8e56fa4..18acf72a5209 100644
--- a/pkgs/by-name/ai/aiken/package.nix
+++ b/pkgs/by-name/ai/aiken/package.nix
@@ -1,6 +1,8 @@
 {
   lib,
   openssl,
+  zstd,
+  libgit2,
   pkg-config,
   rustPlatform,
   fetchFromGitHub,
@@ -19,7 +21,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-BDe1GQtKzE2fyKPDdOEriF4wUxONe/jLfnyHiF/dUh4=";
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    zstd
+    libgit2
+  ];
 
   nativeBuildInputs = [ pkg-config ];
 
