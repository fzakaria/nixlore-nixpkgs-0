From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] Revert "python313Packages.libxml2: force rebuild for code signing issue"
Date: Mon, 29 Dec 2025 15:53:33 +0000
Message-ID: <475079.patch.5f1358edfbed@nixpkgs.nixlore.dev>
In-Reply-To: <475079@nixpkgs.nixlore.dev>
References: <475079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475079/commits/5f1358edfbedf6f3f08dcbca6d3cf7d235451cb2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaning up on `staging-25.11`.

This reverts commit 4256f8b82bf8f7756b2d867216440dc00abbd4b3.
---
 pkgs/development/libraries/libxml2/common.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 88751671c479..4b2f04bbc8f0 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -120,13 +120,6 @@ stdenv'.mkDerivation (finalAttrs: {
     moveToOutput lib/libxml2.a "$static"
   '';
 
-  # TODO: Drop this; works around code signing issue on `staging-next-25.11`.
-  rebuildHack =
-    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 && pythonSupport then
-      true
-    else
-      null;
-
   passthru = {
     inherit pythonSupport;
 
