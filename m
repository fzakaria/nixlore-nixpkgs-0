From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openipmi: fix cross compilation
Date: Sat, 04 Oct 2025 02:59:39 +0000
Message-ID: <448416.patch.ea2ac004ce4c@nixpkgs.nixlore.dev>
In-Reply-To: <448416@nixpkgs.nixlore.dev>
References: <448416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448416/commits/ea2ac004ce4c8eed6c79a8ab279f0971e2d49175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f8fa26d6f6ebdcf51964ddcbf33e160f8d8436d)
(cherry picked from commit 0ae8841c9d367d1fd0dedaca11429d87ebdac693)
---
 pkgs/by-name/op/openipmi/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/op/openipmi/package.nix b/pkgs/by-name/op/openipmi/package.nix
index 0aec715128c1..fada75ad48cb 100644
--- a/pkgs/by-name/op/openipmi/package.nix
+++ b/pkgs/by-name/op/openipmi/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  buildPackages,
   fetchurl,
   popt,
   ncurses,
@@ -18,6 +19,17 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-xi049dp99Cmaw6ZSUI6VlTd1JEAYHjTHayrs69fzAbk=";
   };
 
+  postConfigure = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    substituteInPlace lanserv/Makefile \
+      --replace-fail "sdrcomp/sdrcomp_build -o" "${buildPackages.openipmi}/bin/sdrcomp -o"
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    python3
+  ];
+
   buildInputs = [
     ncurses
     popt
@@ -26,6 +38,10 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  makeFlags = [
+    "BUILD_CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
   outputs = [
     "out"
     "lib"
