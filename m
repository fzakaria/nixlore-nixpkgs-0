From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-extras: `strictDeps` & `__structuredAttrs`
Date: Sat, 13 Jun 2026 15:11:56 +0000
Message-ID: <531394.patch.ac71bc835b27@nixpkgs.nixlore.dev>
In-Reply-To: <531394@nixpkgs.nixlore.dev>
References: <531394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531394/commits/ac71bc835b272af5d0a5f176d9e337febfe213b9
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix store make-content-addressed` gives the same output
before and after this change
---
 pkgs/by-name/gi/git-extras/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gi/git-extras/package.nix b/pkgs/by-name/gi/git-extras/package.nix
index b5f249e263ec..afa1adf78426 100644
--- a/pkgs/by-name/gi/git-extras/package.nix
+++ b/pkgs/by-name/gi/git-extras/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   unixtools,
   which,
 }:
@@ -25,8 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     unixtools.column
     which
   ];
+  buildInputs = [
+    bashNonInteractive
+  ];
 
   dontBuild = true;
+  strictDeps = true;
+  __structuredAttrs = true;
 
   outputs = [
     "out"
