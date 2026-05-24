From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wasmtime: fix meta, changelog url typo & refine license
Date: Sun, 24 May 2026 20:30:37 +0000
Message-ID: <523758.patch.2bb3bae9d6c4@nixpkgs.nixlore.dev>
In-Reply-To: <523758@nixpkgs.nixlore.dev>
References: <523758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523758/commits/2bb3bae9d6c41c644c2249bcc1922dbbce678d25
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b4b7b6c9d15c80bfca9965b26a3ce37eb819fd57)
---
 pkgs/development/python-modules/wasmtime/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wasmtime/default.nix b/pkgs/development/python-modules/wasmtime/default.nix
index 8a7462d11797..5153d709f86e 100644
--- a/pkgs/development/python-modules/wasmtime/default.nix
+++ b/pkgs/development/python-modules/wasmtime/default.nix
@@ -80,8 +80,11 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python WebAssembly runtime powered by Wasmtime";
     homepage = "https://github.com/bytecodealliance/wasmtime-py";
-    changelog = "https://github.com/bytecodealliance/wasmtime-py/releases/tag/{${finalAttrs.src.tag}}";
-    license = lib.licenses.asl20;
+    changelog = "https://github.com/bytecodealliance/wasmtime-py/releases/tag/${finalAttrs.src.tag}";
+    license = [
+      lib.licenses.asl20
+      lib.licenses.llvm-exception
+    ];
     maintainers = with lib.maintainers; [ fab ];
   };
 })
