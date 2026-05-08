From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wasmtime: mark as Linux-only
Date: Fri, 08 May 2026 20:44:37 +0000
Message-ID: <518181.patch.9d7ad2761754@nixpkgs.nixlore.dev>
In-Reply-To: <518181@nixpkgs.nixlore.dev>
References: <518181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518181/commits/9d7ad2761754450083f2bc57b49dcaf3630642a9
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wasmtime/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/wasmtime/default.nix b/pkgs/development/python-modules/wasmtime/default.nix
index 0d6385e2d5ee..03afb4f83759 100644
--- a/pkgs/development/python-modules/wasmtime/default.nix
+++ b/pkgs/development/python-modules/wasmtime/default.nix
@@ -79,5 +79,9 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/bytecodealliance/wasmtime-py/releases/tag/{${finalAttrs.src.tag}}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 })
