From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] onetbb: fix sema-unused-def-lambda-witharg-formal warning
Date: Tue, 19 May 2026 13:12:15 +0000
Message-ID: <521940.patch.6f93c879e939@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/6f93c879e9390f1a31e80c541018dc35db37baa0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/on/onetbb/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index d0d874f84998..c4bbfa48d743 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -1,9 +1,9 @@
-args@{
+{
   lib,
   stdenv,
   fetchFromGitHub,
   cmake,
-  hwloc, # Purposefully shadowed below
+  hwloc,
   ninja,
   pkg-config,
   ctestCheckHook,
@@ -13,7 +13,7 @@ let
   # However, the derivation *does* change, causing rebuilds of packages like Nix.
   # To avoid these pointless rebuilds, we make sure to always use a version of hwloc with CUDA
   # support disabled.
-  hwloc = args.hwloc.override { enableCuda = false; };
+  hwloc_nocuda = hwloc.override { enableCuda = false; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "onetbb";
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    hwloc
+    hwloc_nocuda
   ];
 
   doCheck = !stdenv.hostPlatform.isStatic;
