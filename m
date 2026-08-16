From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: fix build for `pkgsLLVM`
Date: Sun, 16 Aug 2026 11:50:42 +0000
Message-ID: <553298.patch.d6aa029131d1@nixpkgs.nixlore.dev>
In-Reply-To: <553298@nixpkgs.nixlore.dev>
References: <553298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553298/commits/d6aa029131d1ceffab22b0c15376fba2dfd88993
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 7f4becd3b158..cab8a792a49c 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -195,6 +195,10 @@ stdenv.mkDerivation (finalAttrs: {
   # When tcl is not available, only run test targets that don't need it.
   checkTarget = lib.optionalString stdenv.hostPlatform.isStatic "fuzztest sourcetest";
 
+  preCheck = lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.cc.isClang) ''
+    export LD_LIBRARY_PATH="${lib.getLib buildPackages.stdenv.cc.cc.libgcc}/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
+  '';
+
   passthru = {
     tests = {
       inherit (python3Packages) sqlalchemy;
