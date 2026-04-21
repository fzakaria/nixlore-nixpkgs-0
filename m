From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusesoc: update license, adopt
Date: Tue, 21 Apr 2026 16:15:02 +0000
Message-ID: <512131.patch.5defdff4eec7@nixpkgs.nixlore.dev>
In-Reply-To: <512131@nixpkgs.nixlore.dev>
References: <512131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512131/commits/5defdff4eec7db1d5ff58c87078e84fa58cde64b
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fusesoc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fusesoc/package.nix b/pkgs/by-name/fu/fusesoc/package.nix
index 0c0d86c3671f..eae1c06c99f2 100644
--- a/pkgs/by-name/fu/fusesoc/package.nix
+++ b/pkgs/by-name/fu/fusesoc/package.nix
@@ -8,6 +8,7 @@
   gitMinimal,
   openssh,
   writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fusesoc";
@@ -64,11 +65,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     }"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/olofk/fusesoc";
     description = "Package manager and build tools for HDL code";
-    maintainers = [ ];
-    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ VZstless ];
+    license = lib.licenses.bsd2;
     mainProgram = "fusesoc";
   };
 })
