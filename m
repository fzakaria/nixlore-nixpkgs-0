From: =?utf-8?q?Thorbj=C3=B8rn_Lindeijer?= <bjorn@lindeijer.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp: fix build by using vendored libgit2
Date: Mon, 09 Nov 2026 13:33:37 +0000
Message-ID: <585462.patch.fe31bcd70e15@nixpkgs.nixlore.dev>
In-Reply-To: <585462@nixpkgs.nixlore.dev>
References: <585462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585462/commits/fe31bcd70e1543427ec565048691daf6f664ab16
X-GitHub-Login: bjorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoSetupHook now sets LIBGIT2_NO_VENDOR=1 (#537108), but amp's
libgit2-sys 0.16 only accepts libgit2 1.7.x while pkgs.libgit2 is 1.9.
Re-export LIBGIT2_NO_VENDOR=0 so the bundled libgit2 is used again.

Assisted-by: Devin CLI (Claude Opus 5.5)
---
 pkgs/by-name/am/amp/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amp/package.nix b/pkgs/by-name/am/amp/package.nix
index ad97765c01db..ce932eac14be 100644
--- a/pkgs/by-name/am/amp/package.nix
+++ b/pkgs/by-name/am/amp/package.nix
@@ -35,8 +35,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zlib
   ]);
 
-  # Needing libgit2 <=1.8.0
-  #env.LIBGIT2_NO_VENDOR = 1;
+  # libgit2-sys 0.16 requires libgit2 1.7.x, older than pkgs.libgit2, so
+  # override cargoSetupHook's LIBGIT2_NO_VENDOR=1 and use the vendored copy.
+  preBuild = ''
+    export LIBGIT2_NO_VENDOR=0
+  '';
 
   # bundled oniguruma failed on gcc15
   env.RUSTONIG_SYSTEM_LIBONIG = 1;
