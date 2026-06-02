From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "highlight: backport crash fix"
Date: Tue, 02 Jun 2026 16:43:39 +0000
Message-ID: <527206.patch.ebacc396584a@nixpkgs.nixlore.dev>
In-Reply-To: <527206@nixpkgs.nixlore.dev>
References: <527206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527206/commits/ebacc396584ac9680c70159b3d8c0e506399ed20
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3b55193837d3a7c817fe873a65ea34f6057d04ee because the
patch was included in highlight 4.20.
---
 pkgs/tools/text/highlight/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
index 6caa61b1e596..53385e666527 100644
--- a/pkgs/tools/text/highlight/default.nix
+++ b/pkgs/tools/text/highlight/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   getopt,
   lua,
   boost,
@@ -25,14 +24,6 @@ let
       hash = "sha256-fMIyMR9RA60hdy1eniJkvLHK+WJPuVehWMyS9Lt6iQ4=";
     };
 
-    patches = [
-      (fetchpatch {
-        name = "shellscript-crash-fix.patch";
-        url = "https://gitlab.com/saalen/highlight/-/commit/2c0e95290fe7ca26185851f38ac205d81e4b7015.patch";
-        hash = "sha256-aan2s7wKzBO/QbK+Q+Zq1RiyFORJjEYDcscjCAxMJg8=";
-      })
-    ];
-
     enableParallelBuilding = true;
 
     nativeBuildInputs = [
