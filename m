From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] llvmPackages.clang-tools: use correct shell shebang
Date: Tue, 15 Sep 2026 00:50:31 +0000
Message-ID: <563394.patch.c37c7bbcdb0d@nixpkgs.nixlore.dev>
In-Reply-To: <563394@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394/commits/c37c7bbcdb0d1bb51bc497f85194f97be2bf859b
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wrapper is factually a bash script and should therefore use the
correct shebang instead of relying on the leniency of the bash POSIX
mode.
---
 pkgs/development/compilers/llvm/common/clang-tools/wrapper | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
index 6601d6875f8e..247d858b9488 100755
--- a/pkgs/development/compilers/llvm/common/clang-tools/wrapper
+++ b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
@@ -1,4 +1,4 @@
-#!/bin/sh
+#!/usr/bin/env bash
 
 buildcpath() {
   local path after
