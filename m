From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixf, nixt, nixd: 2.9.2 -> 2.9.3
Date: Sat, 19 Sep 2026 19:43:28 +0000
Message-ID: <565023.patch.160c479cfe2c@nixpkgs.nixlore.dev>
In-Reply-To: <565023@nixpkgs.nixlore.dev>
References: <565023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565023/commits/160c479cfe2c337a50fdaf6046fadb84c5bc93f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/nix-community/nixd/releases/tag/2.9.3

Upstream now always links LLVM statically and removed the `llvm_static`
meson option, so stop passing it.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/tools/language-servers/nixd/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 2df99b4665de..9cfaa5008550 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -25,13 +25,13 @@
 let
   nixComponents = nixVersions.nixComponents_2_34;
   common = rec {
-    version = "2.9.2";
+    version = "2.9.3";
 
     src = fetchFromGitHub {
       owner = "nix-community";
       repo = "nixd";
       tag = version;
-      hash = "sha256-rjLF0nTRuPKVyxXjNlkHG6k4SdcSwjNOW26u/qlP8uA=";
+      hash = "sha256-ud2XcAxUUYenNrGyrh4B9LrDcMZ6eJfPkL60lDcanDI=";
     };
 
     nativeBuildInputs = [
@@ -152,8 +152,6 @@ in
 
       nativeBuildInputs = common.nativeBuildInputs ++ [ cmake ];
 
-      mesonFlags = [ (lib.mesonBool "llvm_static" true) ];
-
       disallowedRequisites = [ (lib.getLib llvmPackages.llvm) ];
 
       # See https://github.com/nix-community/nixd/issues/519
