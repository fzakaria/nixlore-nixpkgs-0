From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] chore: bump to latest Jank version
Date: Sun, 24 May 2026 19:55:34 +0000
Message-ID: <523741.patch.52cabfd7a7a2@nixpkgs.nixlore.dev>
In-Reply-To: <523741@nixpkgs.nixlore.dev>
References: <523741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523741/commits/52cabfd7a7a272f07067dca13fdb03d3a1f030da
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Health checked successfully on macOS
---
 pkgs/by-name/ja/jank/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index e74c45b20d17..3235d544bd65 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -42,9 +42,12 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jank-lang";
     repo = "jank";
-    rev = "86cd33b8edb7504209719f43391a185b84211a0c";
-    hash = "sha256-+AN13Njo7SRynfYuskkS5QSvnRCsjq/DWl3XG4fXit0=";
+    #rev = "86cd33b8edb7504209719f43391a185b84211a0c";
+    rev = "7d185b25dacce7950bf7194830aad90c5b1bb6aa";
+    #hash = lib.fakeHash;
+    hash = "sha256-og8BVjFAQwlS2M9js6+5lk6VMZXLuySH+eC5pLvmA8I=";
     fetchSubmodules = true;
+
   };
 
   nativeBuildInputs = [
@@ -69,7 +72,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs ./compiler+runtime/bin/ar-merge
   '';
-
+  # new pkgs must fortify to satisfy nixpkgs tests
   hardeningDisable = [ "fortify" ];
 
   cmakeBuildDir = "compiler+runtime/build";
