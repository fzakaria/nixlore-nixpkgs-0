From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] raxml-mpi: not available on darwin
Date: Sat, 28 Mar 2026 12:46:18 +0000
Message-ID: <504364.patch.84e01306e78f@nixpkgs.nixlore.dev>
In-Reply-To: <504364@nixpkgs.nixlore.dev>
References: <504364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504364/commits/84e01306e78f346a498e1e165a4c8f31682e4bba
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cec6f9074e6e..44a8ba3b41c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11544,7 +11544,14 @@ with pkgs;
     inherit (perlPackages) perl TextFormat;
   };
 
-  raxml-mpi = raxml.override { useMpi = true; };
+  # raxml MPI is not available on darwin
+  raxml-mpi =
+    (raxml.override {
+      useMpi = true;
+    }).overrideAttrs
+      {
+        meta.platforms = [ "x86_64-linux" ];
+      };
 
   ### SCIENCE/MACHINE LEARNING
 
