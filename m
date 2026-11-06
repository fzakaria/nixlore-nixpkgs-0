From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefoxpwa-unwrapped: add missing system libs
Date: Fri, 06 Nov 2026 02:37:50 +0000
Message-ID: <583847.patch.55598c6b86d4@nixpkgs.nixlore.dev>
In-Reply-To: <583847@nixpkgs.nixlore.dev>
References: <583847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583847/commits/55598c6b86d4c495135747a5166b1613734cfede
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
index 434f53096e1d..803736aab366 100644
--- a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
@@ -11,6 +11,7 @@
   nix-update-script,
   nixosTests,
   openssl,
+  zstd,
   pkg-config,
   stdenv,
 }:
@@ -42,7 +43,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
     pkg-config
   ];
-  buildInputs = [ openssl ];
+
+  buildInputs = [
+    openssl
+    zstd
+  ];
 
   env = {
     FFPWA_EXECUTABLES = ""; # .desktop entries generated without any store path references
