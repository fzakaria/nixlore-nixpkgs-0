From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lxqt.lxqt-build-tools: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 14:57:34 +0000
Message-ID: <598332.patch.181f00e05de4@nixpkgs.nixlore.dev>
In-Reply-To: <598332@nixpkgs.nixlore.dev>
References: <598332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598332/commits/181f00e05de4de4bc794acc9befe66e557f2862b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/lxqt-build-tools/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
index 33d6ebdac720..fc2f9852d59e 100644
--- a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   pkg-config,
   qtbase,
@@ -39,6 +40,9 @@ stdenv.mkDerivation rec {
       --replace-fail "cmake_minimum_required(VERSION 3.1.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -47,6 +51,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of lxqt2-transupdate and LXQtTranslateDesktop.sh
     qtbase
     glib
   ];
