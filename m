From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: fix compilation against gcc15
Date: Sat, 13 Sep 2025 13:43:50 +0000
Message-ID: <442628.patch.f9e4e1f8177b@nixpkgs.nixlore.dev>
In-Reply-To: <442628@nixpkgs.nixlore.dev>
References: <442628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442628/commits/f9e4e1f8177b534f675fc089c31a9bd4bef2e554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with: rsync.override { stdenv = gcc15Stdenv; }
---
 pkgs/applications/networking/sync/rsync/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index c87d1015ef4f..99718696cbec 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchurl,
   updateAutotoolsGnuConfigScriptsHook,
   perl,
@@ -34,6 +35,11 @@ stdenv.mkDerivation rec {
   patches = [
     # See: <https://github.com/RsyncProject/rsync/pull/790>
     ./fix-tests-in-darwin-sandbox.patch
+    # fix compilation with gcc15
+    (fetchpatch {
+      url = "https://github.com/RsyncProject/rsync/commit/a4b926dcdce96b0f2cc0dc7744e95747b233500a.patch";
+      hash = "sha256-UiEQJ+p2gtIDYNJqnxx4qKgItKIZzCpkHnvsgoxBmSE=";
+    })
   ];
 
   nativeBuildInputs = [
