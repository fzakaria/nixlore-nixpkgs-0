From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symphony: 5.7.2 -> 5.7.3
Date: Thu, 25 Sep 2025 15:40:32 +0000
Message-ID: <446066.patch.b0b62fc1564d@nixpkgs.nixlore.dev>
In-Reply-To: <446066@nixpkgs.nixlore.dev>
References: <446066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446066/commits/b0b62fc1564dca78b2055ca336ce1e6042e6b905
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/symphony/package.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sy/symphony/package.nix b/pkgs/by-name/sy/symphony/package.nix
index e7a840ba1e06..8dbe496aa554 100644
--- a/pkgs/by-name/sy/symphony/package.nix
+++ b/pkgs/by-name/sy/symphony/package.nix
@@ -4,42 +4,45 @@
   fetchFromGitHub,
   coin-utils,
   coinmp,
-  gfortran,
-  libtool,
   glpk,
   osi,
+  gfortran,
+  libtool,
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "symphony";
-  version = "5.7.2";
+  version = "5.7.3";
 
   outputs = [ "out" ];
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "SYMPHONY";
-    rev = "releases/${version}";
-    hash = "sha256-OdTUMG3iVhjhw5uKtUnsLCZ4DfMjYHm8+/ozfmw7J6c=";
+    tag = "releases/${finalAttrs.version}";
+    hash = "sha256-f97LICRykxhiZiSsSBE9IJBLL/ApWV+utvlHuUhx1PI=";
   };
 
   nativeBuildInputs = [
+    gfortran
     libtool
     pkg-config
-    glpk
-    gfortran
+  ];
+
+  buildInputs = [
+    coin-utils
     coinmp
+    glpk
     osi
-    coin-utils
   ];
 
   meta = {
     description = "Open-source solver, callable library, and development framework for mixed-integer linear programs (MILPs)";
     homepage = "https://www.coin-or.org/SYMPHONY/index.htm";
-    changelog = "https://github.com/coin-or/SYMPHONY/blob/${version}/CHANGELOG.md";
-    platforms = [ "x86_64-linux" ];
+    changelog = "https://github.com/coin-or/SYMPHONY/blob/${finalAttrs.version}/CHANGELOG.md";
+    platforms = lib.platforms.linux;
     license = lib.licenses.epl20;
     maintainers = with lib.maintainers; [ b-rodrigues ];
   };
-}
+})
