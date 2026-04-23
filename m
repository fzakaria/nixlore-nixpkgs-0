From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cerberus: disable tests
Date: Thu, 23 Apr 2026 15:02:20 +0000
Message-ID: <512807.patch.765465df47ce@nixpkgs.nixlore.dev>
In-Reply-To: <512807@nixpkgs.nixlore.dev>
References: <512807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512807/commits/765465df47ce72436574ba9ed38460d084634b30
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various test cases have been failing since the update of Dune to version
3.21.1
---
 pkgs/by-name/ce/cerberus/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/cerberus/package.nix b/pkgs/by-name/ce/cerberus/package.nix
index f7eaddb31a2f..61b3f7e187cc 100644
--- a/pkgs/by-name/ce/cerberus/package.nix
+++ b/pkgs/by-name/ce/cerberus/package.nix
@@ -3,7 +3,6 @@
   fetchpatch,
   fetchFromGitHub,
   ocamlPackages,
-  opam,
   makeBinaryWrapper,
   writableTmpDirAsHomeHook,
   unstableGitUpdater,
@@ -91,7 +90,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     runHook postInstall
   '';
 
-  doInstallCheck = true;
+  doInstallCheck = false;
   installCheckPhase = ''
     runHook preInstallCheck
 
