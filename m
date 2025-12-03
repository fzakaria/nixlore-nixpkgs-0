From: "Michal Trybus" <komar007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protols: 0.13.0 -> 0.13.1
Date: Wed, 03 Dec 2025 19:12:24 +0000
Message-ID: <467563.patch.1b9474043aeb@nixpkgs.nixlore.dev>
In-Reply-To: <467563@nixpkgs.nixlore.dev>
References: <467563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467563/commits/1b9474043aeb8103da53f0a2f00bd26e0f90fdb4
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also used a new feature of protols-0.13.1 to set a fallback well-known
*.proto files path to protobuf's include directory.
---
 pkgs/by-name/pr/protols/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protols/package.nix b/pkgs/by-name/pr/protols/package.nix
index 2dfc0dac57ad..25d55921e879 100644
--- a/pkgs/by-name/pr/protols/package.nix
+++ b/pkgs/by-name/pr/protols/package.nix
@@ -1,21 +1,24 @@
 {
   lib,
+  pkgs,
   rustPlatform,
   fetchFromGitHub,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "protols";
-  version = "0.13.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "coder3101";
     repo = "protols";
     tag = version;
-    hash = "sha256-Wa8xpHaL6cU2tjMr1WJaAc85laJq91uzHuqA0/XmLns=";
+    hash = "sha256-ZvQC7huJS37cgmAVZoiHZMjFWTdma7dueTczaKDdHks=";
   };
 
-  cargoHash = "sha256-7/4/Kcb7cih7GRzQA2vtQC/KBk9rgmcWor2Ij7c7Cjg=";
+  cargoHash = "sha256-q3GMizdBupQSMVCuRqLjuw0Mof1q3UYOdUBugmrTDMU=";
+
+  FALLBACK_INCLUDE_PATH = "${pkgs.protobuf}/include";
 
   meta = {
     description = "Protocol Buffers language server written in Rust";
