From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.pypass: unbreak on darwin
Date: Tue, 01 Dec 2026 08:58:17 +0000
Message-ID: <596021.patch.71df61a7ab79@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021/commits/71df61a7ab798e6264752be5c3176bd5208268d8
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/python-modules/pypass/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
index 0469de579126..74ecb04759ad 100644
--- a/pkgs/development/python-modules/pypass/default.nix
+++ b/pkgs/development/python-modules/pypass/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   buildPythonPackage,
   click,
@@ -74,7 +73,6 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [ "test_show_clip" ];
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Password manager pass in Python";
     mainProgram = "pypass";
     homepage = "https://github.com/aviau/python-pass";
