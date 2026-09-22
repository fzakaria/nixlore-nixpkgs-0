From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.exllamav3: 1.5.0 -> 1.5.4
Date: Tue, 22 Sep 2026 17:12:38 +0000
Message-ID: <565935.patch.85896a2b31d5@nixpkgs.nixlore.dev>
In-Reply-To: <565935@nixpkgs.nixlore.dev>
References: <565935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565935/commits/85896a2b31d5cd5c19f71b47933efde72f548019
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exllamav3/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
index 59301c5686e0..94d9fdd225d2 100644
--- a/pkgs/development/python-modules/exllamav3/default.nix
+++ b/pkgs/development/python-modules/exllamav3/default.nix
@@ -26,6 +26,7 @@ let
   # https://github.com/turboderp-org/exllamav3/issues/44
   # Using unsupported platforms the build will fail
   cudaCapabilities = lib.intersectLists torch.cudaCapabilities [
+    "7.5"
     "8.0"
     "8.6"
     "8.9"
@@ -36,14 +37,14 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "exllamav3";
-  version = "1.5.0";
+  version = "1.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "turboderp-org";
     repo = "exllamav3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gW6A2nWx3lumnJz7r7vxQyC1qM9Agqdr0DiL68yJvAI=";
+    hash = "sha256-0oHiNJkMhWPM0+FQIGJ5SBiiqtJkn9okRlmyjtaL3t0=";
   };
 
   pythonRelaxDeps = [
