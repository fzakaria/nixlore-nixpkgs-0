From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] tbb: tbb_2020 -> tbb_2022
Date: Sun, 14 Sep 2025 19:06:10 +0000
Message-ID: <442977.patch.e0d2a816a5c2@nixpkgs.nixlore.dev>
In-Reply-To: <442977@nixpkgs.nixlore.dev>
References: <442977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442977/commits/e0d2a816a5c25c747b14659ce01ba9ee85398358
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version is maintained, works with LLVM 21, and does not seem
to result in any regressions to immediate reverse dependencies on
`aarch64-linux` any more other than packages already fixed or dropped.
---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b7eb7398fe7..d80c539011b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5629,8 +5629,7 @@ with pkgs;
 
   swi-prolog-gui = swi-prolog.override { withGui = true; };
 
-  # many packages still fail with latest version
-  tbb = tbb_2020;
+  tbb = tbb_2022;
 
   teyjus = callPackage ../development/compilers/teyjus {
     inherit (ocaml-ng.ocamlPackages_4_14) buildDunePackage;
