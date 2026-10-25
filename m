From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dnglab: 0.7.2 -> 0.8.0
Date: Sun, 25 Oct 2026 14:57:30 +0000
Message-ID: <578829.patch.b69fb7a95c5c@nixpkgs.nixlore.dev>
In-Reply-To: <578829@nixpkgs.nixlore.dev>
References: <578829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578829/commits/b69fb7a95c5c402523d600c7a9080ce03e880ae3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dnglab/dnglab/compare/v0.7.2...v0.8.0
(cherry picked from commit b9005da139e0b760824377702afac6ece408def9)
---
 pkgs/by-name/dn/dnglab/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/dn/dnglab/package.nix b/pkgs/by-name/dn/dnglab/package.nix
index bf5b6489bfa9..43c3033643da 100644
--- a/pkgs/by-name/dn/dnglab/package.nix
+++ b/pkgs/by-name/dn/dnglab/package.nix
@@ -5,20 +5,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dnglab";
-  version = "0.7.2";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "dnglab";
     repo = "dnglab";
     rev = "v${finalAttrs.version}";
-    # darwin/linux hash mismatch
-    postFetch = ''
-      rm -rf "$out"/rawler/data/testdata/cameras/Canon/{"EOS REBEL T7i","EOS Rebel T7i"}
-    '';
-    hash = "sha256-uCOdfCeec//5CnkuDEIgCy9B7SsqiXN8oGkoHhJ4N5Y=";
+    hash = "sha256-2I7VOJdeJP4NjSosUpRFyPGtbREDkJvJPXbXWImCgpQ=";
   };
 
-  cargoHash = "sha256-CFtCONFL1qRTg67AxfuEeIqLq/+57xMGbTKKMFPAhuo=";
+  cargoHash = "sha256-BDhfxsd//SJvkiGjaFlZCPLCHFNV55GlzqAN1LDQQfE=";
 
   postInstall = ''
     rm $out/bin/benchmark $out/bin/identify
@@ -28,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Camera RAW to DNG file format converter";
     homepage = "https://github.com/dnglab/dnglab";
     license = lib.licenses.lgpl21Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ VlaDexa ];
     mainProgram = "dnglab";
   };
 })
