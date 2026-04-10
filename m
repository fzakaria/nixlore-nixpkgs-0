From: "haoxian" <haoxianhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cc-switch: use finalAttrs in derivation
Date: Fri, 10 Apr 2026 07:48:21 +0000
Message-ID: <508555.patch.9cf19b255f3e@nixpkgs.nixlore.dev>
In-Reply-To: <508555@nixpkgs.nixlore.dev>
References: <508555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508555/commits/9cf19b255f3e24e697630ddabd443950d9e8866b
X-GitHub-Login: haoxianhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc-switch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
index 4b916d1af356..04d3d36a30c7 100644
--- a/pkgs/by-name/cc/cc-switch/package.nix
+++ b/pkgs/by-name/cc/cc-switch/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cc-switch";
   version = "5.3.0";
 
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "saladday";
     repo = "cc-switch-cli";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-bOvPM/eAhDlqa+ib26aKbYpGxm96bpfa3hQYTcRz6pg=";
   };
 
@@ -45,4 +45,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ haoxian ];
     platforms = lib.platforms.unix;
   };
-}
+})
