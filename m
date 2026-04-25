From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.cut-cross-entropy: make triton dep Linux-only
Date: Sat, 25 Apr 2026 22:32:33 +0000
Message-ID: <513504.patch.e3ac0246d07e@nixpkgs.nixlore.dev>
In-Reply-To: <513504@nixpkgs.nixlore.dev>
References: <513504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513504/commits/e3ac0246d07e357b60d778b4fecc87b1c421e621
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

triton is only available on Linux. Making it conditional allows
cut-cross-entropy to evaluate and build on Darwin.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/development/python-modules/cut-cross-entropy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
index 6b7ecf81b715..dc67a8d655a1 100644
--- a/pkgs/development/python-modules/cut-cross-entropy/default.nix
+++ b/pkgs/development/python-modules/cut-cross-entropy/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -43,6 +44,8 @@ buildPythonPackage {
 
   dependencies = [
     torch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     triton
   ];
 
