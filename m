From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrs: add missing zstd build dependencies
Date: Sun, 08 Nov 2026 18:49:48 +0000
Message-ID: <585046.patch.1b00b55cfd35@nixpkgs.nixlore.dev>
In-Reply-To: <585046@nixpkgs.nixlore.dev>
References: <585046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585046/commits/1b00b55cfd357af2525f1ee3ce940e3537c89f73
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electrs/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/electrs/package.nix b/pkgs/by-name/el/electrs/package.nix
index a2bfdb2ca7be..64f21b630ec6 100644
--- a/pkgs/by-name/el/electrs/package.nix
+++ b/pkgs/by-name/el/electrs/package.nix
@@ -2,7 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
   rocksdb_9_10,
+  zstd,
 }:
 
 let
@@ -25,7 +27,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   # needed for librocksdb-sys
-  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [ zstd ];
 
   env = {
     # link rocksdb dynamically
