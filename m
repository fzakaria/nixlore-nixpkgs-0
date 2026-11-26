From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unrar-free: 0.4.0 -> 0.7.0
Date: Thu, 26 Nov 2026 05:23:45 +0000
Message-ID: <593446.patch.c56ea4d160ee@nixpkgs.nixlore.dev>
In-Reply-To: <593446@nixpkgs.nixlore.dev>
References: <593446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593446/commits/c56ea4d160ee285e7fb6e2ebacd473f7a4e3eb87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar-free/package.nix   | 12 +++---------
 pkgs/by-name/un/unrar-free/setup-hook.sh |  2 +-
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/un/unrar-free/package.nix b/pkgs/by-name/un/unrar-free/package.nix
index 7122d83f973d..34ecfade007c 100644
--- a/pkgs/by-name/un/unrar-free/package.nix
+++ b/pkgs/by-name/un/unrar-free/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  argp-standalone,
   fetchFromGitLab,
   autoreconfHook,
   libarchive,
@@ -11,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unrar-free";
-  version = "0.4.0";
+  version = "0.7.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bgermann";
     repo = "unrar-free";
     tag = finalAttrs.version;
-    hash = "sha256-XjcwKkPHptIr+hr+kzXhDUzE62gqTXquv0SzRoWBM14=";
+    hash = "sha256-XCBIkpejWcJCQssuwnsQqGa6hylMG81VUGtuEcFdiHI=";
   };
 
   outputs = [
@@ -35,13 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libarchive
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    argp-standalone
   ];
 
-  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-largp";
-
   setupHook = ./setup-hook.sh;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -53,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       unrar-free is a free software version of the non-free unrar utility.
 
       This program is a simple command-line front-end to libarchive, and can list
-      and extract RAR archives but also other formats supported by libarchive.
+      and extract RAR archives.
 
       It does not rival the non-free unrar in terms of features, but
       special care has been taken to ensure it meets most user's needs.
diff --git a/pkgs/by-name/un/unrar-free/setup-hook.sh b/pkgs/by-name/un/unrar-free/setup-hook.sh
index 347bf4c125d2..83403969b4d8 100644
--- a/pkgs/by-name/un/unrar-free/setup-hook.sh
+++ b/pkgs/by-name/un/unrar-free/setup-hook.sh
@@ -1,5 +1,5 @@
 unpackCmdHooks+=(_tryUnrarFree)
 _tryUnrarFree() {
     if ! [[ "$curSrc" =~ \.rar$ ]]; then return 1; fi
-    unrar-free -x "$curSrc" >/dev/null
+    unrar-free x "$curSrc" >/dev/null
 }
