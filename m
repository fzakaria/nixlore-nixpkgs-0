From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paddlepaddle: fix build
Date: Fri, 06 Mar 2026 03:37:59 +0000
Message-ID: <497072.patch.04d2b84122be@nixpkgs.nixlore.dev>
In-Reply-To: <497072@nixpkgs.nixlore.dev>
References: <497072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497072/commits/04d2b84122beaf95fe4138c798b32dfa1080d78f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlepaddle/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index 5f29ff5330a2..b43ed3795ee3 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -74,7 +74,7 @@ buildPythonPackage {
   buildInputs = lib.optionals cudaSupport [ rdma-core ];
 
   pythonRelaxDeps = [
-    opt-einsum
+    "opt_einsum"
   ];
 
   dependencies = [
@@ -135,7 +135,6 @@ buildPythonPackage {
   passthru.updateScript = ./update.sh;
 
   meta = {
-    broken = true;
     description = "Machine Learning Framework from Industrial Practice";
     homepage = "https://github.com/PaddlePaddle/Paddle";
     license = lib.licenses.asl20;
