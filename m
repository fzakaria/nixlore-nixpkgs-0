From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keyutils: enable strictDeps
Date: Wed, 12 Aug 2026 11:16:50 +0000
Message-ID: <551826.patch.038b43437bf6@nixpkgs.nixlore.dev>
In-Reply-To: <551826@nixpkgs.nixlore.dev>
References: <551826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551826/commits/038b43437bf6e0325c04592c81c0b63f2caa5b85
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyutils/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ke/keyutils/package.nix b/pkgs/by-name/ke/keyutils/package.nix
index 27aed7860413..615b9b12e5a2 100644
--- a/pkgs/by-name/ke/keyutils/package.nix
+++ b/pkgs/by-name/ke/keyutils/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
 }:
 
@@ -34,6 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
+  strictDeps = true;
+
   makeFlags = lib.optionals stdenv.hostPlatform.isStatic [ "NO_SOLIB=1" ];
 
   outputs = [
