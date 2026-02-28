From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.paddlepaddle: mark broken
Date: Sat, 28 Feb 2026 05:17:01 +0000
Message-ID: <495096.patch.6131c6757d5f@nixpkgs.nixlore.dev>
In-Reply-To: <495096@nixpkgs.nixlore.dev>
References: <495096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495096/commits/6131c6757d5f8764294d9de20a5fb62734c64b0d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build with

    sed: -e expression #1, char 24: unknown option to `s'
---
 pkgs/development/python-modules/paddlepaddle/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index 9d18906c8e3a..5f29ff5330a2 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -135,6 +135,7 @@ buildPythonPackage {
   passthru.updateScript = ./update.sh;
 
   meta = {
+    broken = true;
     description = "Machine Learning Framework from Industrial Practice";
     homepage = "https://github.com/PaddlePaddle/Paddle";
     license = lib.licenses.asl20;
