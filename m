From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/85] python3Packages.cut-cross-entropy: make triton dep Linux-only
Date: Sun, 24 May 2026 16:41:14 +0000
Message-ID: <523674.patch.7590b3bc0c8f@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/7590b3bc0c8f5ca0c0e84b4720f590f107d74f65
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

triton is only available on Linux. Making it conditional allows
cut-cross-entropy to evaluate and build on Darwin.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/development/python-modules/cut-cross-entropy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
index 6b7ecf81b715..fdef1fff6534 100644
--- a/pkgs/development/python-modules/cut-cross-entropy/default.nix
+++ b/pkgs/development/python-modules/cut-cross-entropy/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -43,6 +44,7 @@ buildPythonPackage {
 
   dependencies = [
     torch
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     triton
   ];
 
