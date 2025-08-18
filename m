From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] build2: unpin LLVM
Date: Mon, 18 Aug 2025 05:48:04 +0000
Message-ID: <434642.patch.3879ede2ddf2@nixpkgs.nixlore.dev>
In-Reply-To: <434642@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642/commits/3879ede2ddf2a44346cd59648b2506b98ecf97c2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/build2/bootstrap.nix | 2 +-
 pkgs/development/tools/build-managers/build2/default.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/build2/bootstrap.nix b/pkgs/development/tools/build-managers/build2/bootstrap.nix
index d853adc83ebf..6ef211423641 100644
--- a/pkgs/development/tools/build-managers/build2/bootstrap.nix
+++ b/pkgs/development/tools/build-managers/build2/bootstrap.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
     # Build2 needs to use lld on Darwin because it creates thin archives when it detects `llvm-ar`,
     # which ld64 does not support.
-    (lib.getBin buildPackages.llvmPackages_16.lld)
+    (lib.getBin buildPackages.llvmPackages.lld)
   ];
 
   doCheck = true;
diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
index 853a4491d8d7..0c73acf952b4 100644
--- a/pkgs/development/tools/build-managers/build2/default.nix
+++ b/pkgs/development/tools/build-managers/build2/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
 
     # Build2 needs to use lld on Darwin because it creates thin archives when it detects `llvm-ar`,
     # which ld64 does not support.
-    (lib.getBin buildPackages.llvmPackages_16.lld)
+    (lib.getBin buildPackages.llvmPackages.lld)
   ];
 
   postPatch = ''
