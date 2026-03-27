From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mafft: Apply upstream extern patch to fix build
Date: Fri, 27 Mar 2026 08:01:16 +0000
Message-ID: <503981.patch.65e232ed2d04@nixpkgs.nixlore.dev>
In-Reply-To: <503981@nixpkgs.nixlore.dev>
References: <503981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503981/commits/65e232ed2d046a4aaaef0ed32f95664556c644c5
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mafft/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ma/mafft/package.nix b/pkgs/by-name/ma/mafft/package.nix
index 5b0aded430e5..f4ef9ab1bcee 100644
--- a/pkgs/by-name/ma/mafft/package.nix
+++ b/pkgs/by-name/ma/mafft/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   runCommand,
   mafft,
 }:
@@ -17,6 +18,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VNe00r12qEkLEbpZdJCe5xZ73JA3uAmuAeG+eSeRDI0=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "reduce-extern-symbols-alpine-compat";
+      url = "https://gitlab.com/sysimm/mafft/-/commit/aa3b7d54e0a05c5ed7d665c094c3d89f2b6a907f.patch";
+      hash = "sha256-g89cFcnrLMlU/RLhS1kzCYPd5BWaH7wdz6tR+Ys3bVE=";
+    })
+  ];
+
   preBuild = ''
     cd ./core
     make clean
