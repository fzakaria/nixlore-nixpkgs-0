From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsync: 0.6.3-unstable-2025-05-29 -> 0.6.4
Date: Mon, 18 May 2026 00:01:32 +0000
Message-ID: <521403.patch.8dfe329ef7af@nixpkgs.nixlore.dev>
In-Reply-To: <521403@nixpkgs.nixlore.dev>
References: <521403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521403/commits/8dfe329ef7af986f515f9d37f5b3f2e51c9fe234
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cph6/zsync/compare/a5cb28f923dd3cfdeb65e2930dd1faa727c2abf8...0.6.4
---
 pkgs/by-name/zs/zsync/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zs/zsync/package.nix b/pkgs/by-name/zs/zsync/package.nix
index d7f0fa2a63f8..8661ab43b273 100644
--- a/pkgs/by-name/zs/zsync/package.nix
+++ b/pkgs/by-name/zs/zsync/package.nix
@@ -3,17 +3,18 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  perl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsync";
-  version = "0.6.3-unstable-2025-05-29";
+  version = "0.6.4";
 
   src = fetchFromGitHub {
     owner = "cph6";
     repo = "zsync";
-    rev = "a5cb28f923dd3cfdeb65e2930dd1faa727c2abf8";
-    hash = "sha256-gJs1P83AKWGipspeoFCSibZH+X6mmj3aL4+yjGO2YJo=";
+    tag = finalAttrs.version;
+    hash = "sha256-qZSjh23snJHWmrIUxRvpu5pZ1G3rJcnl08WGEEM+0Jw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/c";
@@ -41,9 +42,14 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
   ];
 
+  doCheck = true;
+
+  nativeCheckInputs = [ perl ];
+
   meta = {
-    homepage = "https://github.com/cph6/zsync";
     description = "File distribution system using the rsync algorithm";
+    homepage = "https://github.com/cph6/zsync";
+    changelog = "https://github.com/cph6/zsync/raw/refs/tags/${finalAttrs.src.tag}/c/NEWS";
     license = lib.licenses.artistic2;
     maintainers = with lib.maintainers; [
       viric
