From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Revert "keepassxc: fix CVE-2026-69150"
Date: Sat, 31 Oct 2026 03:21:26 +0000
Message-ID: <581250.patch.628715f364d5@nixpkgs.nixlore.dev>
In-Reply-To: <581250@nixpkgs.nixlore.dev>
References: <581250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581250/commits/628715f364d5694fc8ca97f99077f15b0c0ecdf3
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1b3e3b7e1adcb1356c434ccd31715244d12384ef.

Not-cherry-picked-because: This revert is necessary to facilitate future backports, and is reapplied cleanly later on this patch set
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/ke/keepassxc/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 73ae52d0ab99..8d82df3b9edb 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   libsForQt5,
 
@@ -64,12 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./darwin.patch
-
-    (fetchpatch2 {
-      name = "CVE-2026-69150.patch";
-      url = "https://github.com/keepassxreboot/keepassxc/commit/6a534f38c61295d60b0e937739a12511e76dbfeb.patch?full_index=1";
-      hash = "sha256-izHjFIqtBcMXK3XMPvSKv1d/1I5It59ClGrrcCz6lL4=";
-    })
   ];
 
   cmakeFlags = [
