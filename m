From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gex: update upstream
Date: Tue, 23 Sep 2025 09:33:04 +0000
Message-ID: <445477.patch.664860634cc9@nixpkgs.nixlore.dev>
In-Reply-To: <445477@nixpkgs.nixlore.dev>
References: <445477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445477/commits/664860634cc92ed25e61b844db97e45497cf1fc6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see readme at https://github.com/Piturnah/gex
---
 pkgs/by-name/ge/gex/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
index 5c1a38d66f17..e3a49469b719 100644
--- a/pkgs/by-name/ge/gex/package.nix
+++ b/pkgs/by-name/ge/gex/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitHub,
+  fetchFromGitea,
   pkg-config,
   libgit2,
   nix-update-script,
@@ -13,10 +13,11 @@ rustPlatform.buildRustPackage rec {
   pname = "gex";
   version = "0.6.4";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "Piturnah";
     repo = "gex";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-Xer7a3UtFIv3idchI7DfZ5u6qgDW/XFWi5ihtcREXqo=";
   };
 
@@ -41,8 +42,8 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Git Explorer: cross-platform git workflow improvement tool inspired by Magit";
-    homepage = "https://github.com/Piturnah/gex";
-    changelog = "https://github.com/Piturnah/gex/releases/tag/${src.rev}";
+    homepage = "https://codeberg.org/Piturnah/gex";
+    changelog = "https://codeberg.org/Piturnah/gex/releases/tag/${src.tag}";
     license = with licenses; [
       asl20 # or
       mit
