From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] penpot-desktop: 0.23.2 -> 1.0.1
Date: Tue, 24 Nov 2026 15:04:41 +0000
Message-ID: <592613.patch.0b45cad7f807@nixpkgs.nixlore.dev>
In-Reply-To: <592613@nixpkgs.nixlore.dev>
References: <592613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592613/commits/0b45cad7f807864912a91806b847698a57c7ddc6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/author-more/penpot-desktop/releases/tag/v1.0.1
Diff: https://github.com/author-more/penpot-desktop/compare/v0.23.2...v1.0.1
---
 pkgs/by-name/pe/penpot-desktop/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pe/penpot-desktop/package.nix b/pkgs/by-name/pe/penpot-desktop/package.nix
index 0c88f18200f2..ec93078077d8 100644
--- a/pkgs/by-name/pe/penpot-desktop/package.nix
+++ b/pkgs/by-name/pe/penpot-desktop/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   copyDesktopItems,
-  electron_42,
+  electron_45,
   fetchFromGitHub,
   jq,
   makeDesktopItem,
@@ -15,25 +15,20 @@ let
   description = "Unofficial desktop application for the open-source design tool, Penpot";
   icon = "penpot";
   nodejs = nodejs_24;
-  electron = electron_42;
+  electron = electron_45;
 in
 buildNpmPackage rec {
   pname = "penpot-desktop";
-  version = "0.23.2";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "author-more";
     repo = "penpot-desktop";
     tag = "v${version}";
-    hash = "sha256-V/JqrEkag6tVcq46wqLdheJqSAFmfeEVxueIgeuyToA=";
+    hash = "sha256-8m3q2hSDwDKstTxVt9NVVB3y2O5kmac7RcY6oDswAmY=";
   };
 
-  makeCacheWritable = true;
-  npmFlags = [
-    "--engine-strict"
-    "--legacy-peer-deps"
-  ];
-  npmDepsHash = "sha256-5CD/sK/DYfzIgnuvTi4OevtyNLEOTedmuStrg4ru14A=";
+  npmDepsHash = "sha256-7u5+MILiIHybHsEgYg+GDGPujlxgaOTxaZ3MKdb3wWU=";
   # Do not run the default build script as it leads to errors caused by the electron-builder configuration
   dontNpmBuild = true;
 
