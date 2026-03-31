From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjwt: 1.18.1 -> 3.3.2
Date: Tue, 31 Mar 2026 23:27:12 +0000
Message-ID: <505488.patch.397ff2d5ce97@nixpkgs.nixlore.dev>
In-Reply-To: <505488@nixpkgs.nixlore.dev>
References: <505488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505488/commits/397ff2d5ce976642052d388abb7caf907a02154e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/benmcollins/libjwt/compare/v1.18.1...v3.3.2
---
 pkgs/by-name/li/libjwt/package.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libjwt/package.nix b/pkgs/by-name/li/libjwt/package.nix
index df33c4c12703..b5afb5583229 100644
--- a/pkgs/by-name/li/libjwt/package.nix
+++ b/pkgs/by-name/li/libjwt/package.nix
@@ -1,34 +1,50 @@
 {
   stdenv,
   lib,
+  check,
+  cmake,
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
   jansson,
   openssl,
+  runtimeShell,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libjwt";
-  version = "1.18.1";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "benmcollins";
     repo = "libjwt";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-0gFMeSW4gfbI6MUctcN8UuKhMDswaT8BzHTV2VuwZzc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k8478rW9ovFS0kSo1Zk/nobNgOvEOtAc/zbnw3ciEwc=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail /bin/bash "${runtimeShell}"
+  '';
+
   buildInputs = [
     jansson
     openssl
   ];
+
   nativeBuildInputs = [
-    autoreconfHook
+    cmake
     pkg-config
   ];
 
+  doCheck = true;
+
+  checkInputs = [
+    check
+  ];
+
   meta = {
+    changelog = "https://github.com/benmcollins/libjwt/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/benmcollins/libjwt";
     description = "JWT C Library";
     license = lib.licenses.mpl20;
