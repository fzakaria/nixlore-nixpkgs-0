From: "Venkat-Sundaraneedi" <venkat.subrahmanyam.34@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anchor: 1.1.2 -> 1.2.0
Date: Sat, 05 Sep 2026 17:38:27 +0000
Message-ID: <560268.patch.29f0b1049cc6@nixpkgs.nixlore.dev>
In-Reply-To: <560268@nixpkgs.nixlore.dev>
References: <560268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560268/commits/29f0b1049cc6a2431ea87e2e05f2a8b2122cf143
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/otter-sec/anchor/compare/v1.1.2...v1.2.0

Changelog: https://github.com/otter-sec/anchor/blob/v1.2.0/CHANGELOG.md
---
 pkgs/by-name/an/anchor/package.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/an/anchor/package.nix b/pkgs/by-name/an/anchor/package.nix
index bd8e0316c6da..d5f2e49ad1c1 100644
--- a/pkgs/by-name/an/anchor/package.nix
+++ b/pkgs/by-name/an/anchor/package.nix
@@ -2,33 +2,21 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "anchor";
-  version = "1.1.2";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "otter-sec";
     repo = "anchor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/aDNw+Up48NZZIjEKXj4M2UIbcCt766Tv0eOlFau2gQ=";
+    hash = "sha256-lbNAMEqRYkyRojs8r9pDZI36DTBzHuyP7LSvHd5cZi8=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-oEgWfklxjP8+TxrhDKJgcTsanpqJpEiHXJyir8neYj8=";
-
-  # Upstream patch to fix cargo metadata discovery on macOS Nix sandboxes.
-  # Replaces fragile subprocess-cwd approach with in-process manifest path
-  # resolution. Remove on next version bump (included in v1.1.3+).
-  # See: https://github.com/otter-sec/anchor/pull/4757
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/otter-sec/anchor/commit/25bf2112b67d84e5bc406d7eac2919c90d8e54ed.patch";
-      hash = "sha256-q5OGNoUGPuCNHgaZNo9fmUxqQnFH2MhRW4ZefX+Of0Y=";
-    })
-  ];
+  cargoHash = "sha256-8AX5G2j9KMjq6vaby4/RGXXSDHNwJsYiEYHJsoeDJaM=";
 
   # Only build the anchor-cli package
   cargoBuildFlags = [
