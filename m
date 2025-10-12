From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corto: fix build with cmake4
Date: Sun, 12 Oct 2025 22:48:10 +0000
Message-ID: <451489.patch.516179d46b4f@nixpkgs.nixlore.dev>
In-Reply-To: <451489@nixpkgs.nixlore.dev>
References: <451489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451489/commits/516179d46b4f7e64d88c4da4994703e3977f0a35
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corto/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/co/corto/package.nix b/pkgs/by-name/co/corto/package.nix
index acf0517e0c10..b261417b0f59 100644
--- a/pkgs/by-name/co/corto/package.nix
+++ b/pkgs/by-name/co/corto/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
 }:
 
@@ -16,6 +17,14 @@ stdenv.mkDerivation {
     hash = "sha256-0OUijrf+0ZNv3oYko2r8Kp9zgtg8b9RPL7DXHf15Ryc=";
   };
 
+  patches = [
+    # cmake minimum required 3.10
+    (fetchpatch {
+      url = "https://github.com/cnr-isti-vclab/corto/commit/6a49a72f6f1935f3a197727ebfdb0dc9dd02b46a.patch?full_index=1";
+      hash = "sha256-KQKGG7Edm2mbPvRguAouXW2dxfrx/L5MfKl2c7jf4Es=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
