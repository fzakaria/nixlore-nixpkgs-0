From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.hmmlearn: unbreak on darwin
Date: Tue, 01 Dec 2026 08:58:14 +0000
Message-ID: <596021.patch.cda083a35bf7@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021/commits/cda083a35bf7122190bd07b4879c7020b828c81f
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/python-modules/hmmlearn/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/hmmlearn/default.nix b/pkgs/development/python-modules/hmmlearn/default.nix
index 657556bcfe0d..85702551d791 100644
--- a/pkgs/development/python-modules/hmmlearn/default.nix
+++ b/pkgs/development/python-modules/hmmlearn/default.nix
@@ -10,7 +10,6 @@
   setuptools-scm,
   cython,
   pytestCheckHook,
-  stdenv, # for meta.broken
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -59,7 +58,5 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/hmmlearn/hmmlearn";
     license = lib.licenses.bsd3;
     maintainers = [ ];
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
