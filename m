From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ghidra: add updateScript
Date: Wed, 08 Oct 2025 23:05:55 +0000
Message-ID: <450105.patch.d5176999cd86@nixpkgs.nixlore.dev>
In-Reply-To: <450105@nixpkgs.nixlore.dev>
References: <450105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450105/commits/d5176999cd863c4d568d1394fe94185cceea0409
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghidra/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/gh/ghidra/package.nix b/pkgs/by-name/gh/ghidra/package.nix
index 1811d6d88ed0..0b3842acff1a 100644
--- a/pkgs/by-name/gh/ghidra/package.nix
+++ b/pkgs/by-name/gh/ghidra/package.nix
@@ -15,6 +15,8 @@
   ghidra-extensions,
   python3,
   python3Packages,
+  writeShellApplication,
+  nix-update,
 }:
 
 let
@@ -207,6 +209,15 @@ stdenv.mkDerivation (finalAttrs: {
       ;
 
     withExtensions = callPackage ./with-extensions.nix { ghidra = finalAttrs.finalPackage; };
+
+    updateScript = lib.getExe (writeShellApplication {
+      name = "ghidra-update";
+      runtimeInputs = [ nix-update ];
+      text = ''
+        nix-update --version-regex 'Ghidra_(.*)_build' ghidra
+        eval "$(nix-build --no-out-link -A ghidra.mitmCache.updateScript)"
+      '';
+    });
   };
 
   meta = {
