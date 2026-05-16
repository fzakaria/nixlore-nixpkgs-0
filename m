From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wasmtime: fix meta, changelog url typo & refine license
Date: Sat, 16 May 2026 22:54:32 +0000
Message-ID: <521114.patch.b4b7b6c9d15c@nixpkgs.nixlore.dev>
In-Reply-To: <521114@nixpkgs.nixlore.dev>
References: <521114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521114/commits/b4b7b6c9d15c80bfca9965b26a3ce37eb819fd57
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wasmtime/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wasmtime/default.nix b/pkgs/development/python-modules/wasmtime/default.nix
index a45f7150c493..f6d49939a8d5 100644
--- a/pkgs/development/python-modules/wasmtime/default.nix
+++ b/pkgs/development/python-modules/wasmtime/default.nix
@@ -78,8 +78,11 @@ buildPythonPackage (finalAttrs: {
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
