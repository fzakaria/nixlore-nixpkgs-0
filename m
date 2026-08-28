From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/82] bees: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:26 +0000
Message-ID: <557451.patch.c6497b9e9484@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/c6497b9e94849d4d1b3667fd60a9f3fcb7b18ae4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344141697
---
 pkgs/by-name/be/bees/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/be/bees/package.nix b/pkgs/by-name/be/bees/package.nix
index c29b5c0545fa..88c237730baf 100644
--- a/pkgs/by-name/be/bees/package.nix
+++ b/pkgs/by-name/be/bees/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   makeWrapper,
   nixosTests,
+  fetchpatch,
 
   stdenv,
   # Build inputs
@@ -25,6 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qaiRWRd9+ElJ40QGOS3AxT2NvF3phQCyPnVz6RfTt8c=";
   };
 
+  patches = [
+    # fix build w/ glibc-2.44
+    (fetchpatch {
+      url = "https://github.com/Zygo/bees/commit/14c82dce8a7e9714d6f9cd03229e0fb55460aa25.patch";
+      hash = "sha256-bAYacaS3u01XdlM/8+baD+sMuCOyYDtSis4NvTkx8jk=";
+    })
+  ];
+
   buildInputs = [
     btrfs-progs # for btrfs/ioctl.h
     util-linux # for uuid.h
