From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassxc: fix CVE-2026-69150
Date: Sat, 17 Oct 2026 19:22:55 +0000
Message-ID: <575370.patch.1b3e3b7e1adc@nixpkgs.nixlore.dev>
In-Reply-To: <575370@nixpkgs.nixlore.dev>
References: <575370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575370/commits/1b3e3b7e1adcb1356c434ccd31715244d12384ef
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b2cf585dabdd27a02bfde2b1bba2194b6bb3f53)
---
 pkgs/by-name/ke/keepassxc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 8d82df3b9edb..73ae52d0ab99 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   libsForQt5,
 
@@ -63,6 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./darwin.patch
+
+    (fetchpatch2 {
+      name = "CVE-2026-69150.patch";
+      url = "https://github.com/keepassxreboot/keepassxc/commit/6a534f38c61295d60b0e937739a12511e76dbfeb.patch?full_index=1";
+      hash = "sha256-izHjFIqtBcMXK3XMPvSKv1d/1I5It59ClGrrcCz6lL4=";
+    })
   ];
 
   cmakeFlags = [
