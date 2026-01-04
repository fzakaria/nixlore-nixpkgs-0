From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-js: fix build by pinning to gcc14
Date: Sun, 04 Jan 2026 14:46:54 +0000
Message-ID: <476867.patch.22d08e2cb892@nixpkgs.nixlore.dev>
In-Reply-To: <476867@nixpkgs.nixlore.dev>
References: <476867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476867/commits/22d08e2cb892c18a676cef8afbe698737ba4975e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/475586.

See https://github.com/NixOS/nixpkgs/issues/475479.
---
 pkgs/by-name/pr/protoc-gen-js/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/protoc-gen-js/package.nix b/pkgs/by-name/pr/protoc-gen-js/package.nix
index d2cf00a12afd..57ede878199f 100644
--- a/pkgs/by-name/pr/protoc-gen-js/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-js/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  gcc14Stdenv,
   lib,
   buildBazelPackage,
   bazel_7,
@@ -7,7 +8,17 @@
   cctools,
 }:
 
-buildBazelPackage rec {
+let
+  # fails to build with gcc15, see https://github.com/NixOS/nixpkgs/issues/475586
+  buildBazelPackage' =
+    if stdenv.cc.isGNU then
+      buildBazelPackage.override {
+        stdenv = gcc14Stdenv;
+      }
+    else
+      buildBazelPackage;
+in
+buildBazelPackage' rec {
   pname = "protoc-gen-js";
   version = "3.21.4";
 
