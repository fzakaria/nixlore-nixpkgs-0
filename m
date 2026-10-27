From: "Tim Quelch" <tim@tquelch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "duckdb: fix unittest progress output exceeding Hydra log limit"
Date: Tue, 27 Oct 2026 02:50:54 +0000
Message-ID: <579495.patch.85e73b5f186a@nixpkgs.nixlore.dev>
In-Reply-To: <579495@nixpkgs.nixlore.dev>
References: <579495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579495/commits/85e73b5f186ac95af367d3b54045c8919dd2d6ef
X-GitHub-Login: TimQuelch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4eb94438d0dfbb671334bd56c3c6cc36cc4f317d.

Fixed upstream in 2.0.1
---
 pkgs/by-name/du/duckdb/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 7afc85edac95..54765e5212e1 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   ninja,
   openssl,
@@ -48,19 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
   };
 
-  patches = [
-    # Fix uninitialized terminal width in the unittest progress reporter.
-    # It padded every progress line to a garbage width when stdin is not a TTY and
-    # blew up the build log past Hydra's limit.
-    # Patch is merged upstream and should be in DuckDB >=2.0.1
-    # https://github.com/NixOS/nixpkgs/issues/570642
-    # https://github.com/duckdb/duckdb/pull/27894
-    (fetchpatch2 {
-      url = "https://github.com/duckdb/duckdb/commit/95e44bf80b7306eac421a16b87507bdec5aa3321.patch?full_index=1";
-      hash = "sha256-aDGSpXsvOTz8ywsboSeeDDeKtEUOlt+CPsiJq6jrY70=";
-    })
-  ];
-
   outputs = [
     "out"
     "lib"
